/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.Axioms.ProperForcingAxiom
public import TopologyByExample.Spaces.OmegaOne
import TopologyByExample.Axioms.PseudoIntersectionAlephOne

/-!
# Unbounded sets that leave gaps in many sequences

The Proper Forcing Axiom gives, for `ℵ₁` sequences of countable ordinals and an unbounded set `E`
of countable ordinals, an unbounded subset `D` of `E` such that each sequence `b` has an index `i`
with `D ∩ (b i, b (i + 1)] = ∅`. The forcing consists of the bounded sets with this property,
ordered by end-extension. It is proper because `ℵ₁` functions on a countable set are dominated by
one function.

This file was written by Claude Opus 5.6 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

public section

open Set Filter Function
open scoped Cardinal Ordinal

namespace TopologyByExample.OpenProblems.Resolved.ClubGaps

open SetTheory

/-- The set `d` misses one of the intervals `(b i, b (i + 1)]`. -/
@[expose] def HasGap (d : Set OmegaOne) (b : ℕ → OmegaOne) : Prop :=
  ∃ i, ∀ x ∈ d, b i < x → b (i + 1) < x

variable {ι : Type} (b : ι → ℕ → OmegaOne) (E : Set OmegaOne)

/-- The bounded subsets of `E` that leave a gap in each of the given sequences. -/
structure Cond where
  /-- The set of ordinals. -/
  carrier : Set OmegaOne
  /-- An upper bound of the set. -/
  top : OmegaOne
  /-- The set is contained in `E`. -/
  subset : carrier ⊆ E
  /-- The bound is an upper bound. -/
  le_top : ∀ x ∈ carrier, x ≤ top
  /-- The set leaves a gap in each sequence. -/
  gap : ∀ ν, HasGap carrier (b ν)

namespace Cond

variable {b E}

/-- Conditions are ordered by end-extension. -/
instance : Preorder (Cond b E) where
  le p q := p.top ≤ q.top ∧ ∀ x ≤ p.top, x ∈ p.carrier ↔ x ∈ q.carrier
  le_refl p := ⟨le_rfl, fun _ _ ↦ Iff.rfl⟩
  le_trans p q r h k := ⟨h.1.trans k.1, fun x hx ↦ (h.2 x hx).trans (k.2 x (hx.trans h.1))⟩

theorem le_def {p q : Cond b E} :
    p ≤ q ↔ p.top ≤ q.top ∧ ∀ x ≤ p.top, x ∈ p.carrier ↔ x ∈ q.carrier := Iff.rfl

instance : Nonempty (Cond b E) :=
  ⟨⟨∅, ⊥, empty_subset _, fun _ h ↦ h.elim, fun _ ↦ ⟨0, fun _ h ↦ h.elim⟩⟩⟩

/-- Adding one ordinal above the bound keeps a gap. -/
theorem gap_insert {d : Set OmegaOne} {m α : OmegaOne} {b : ℕ → OmegaOne} (hd : ∀ x ∈ d, x ≤ m)
    (hα : m < α) (h : HasGap d b) : HasGap (insert α d) b := by
  by_cases h₁ : ∃ i, b (i + 1) ≤ b i
  · obtain ⟨i, hi⟩ := h₁
    exact ⟨i, fun x _ hx ↦ hi.trans_lt hx⟩
  push Not at h₁
  by_cases h₂ : ∃ i, α ≤ b i
  · obtain ⟨i, hi⟩ := h₂
    refine ⟨i, fun x hx hix ↦ ?_⟩
    rcases hx with rfl | hx
    · exact absurd hix hi.not_gt
    · exact absurd (hα.trans_le (hi.trans hix.le)) (hd x hx).not_gt
  push Not at h₂
  obtain ⟨i, hi⟩ := h
  refine ⟨i, fun x hx hix ↦ ?_⟩
  rcases hx with rfl | hx
  · exact h₂ _
  · exact hi x hx hix

/-- Add an ordinal of `E` above the bound. -/
def extend (p : Cond b E) (α : OmegaOne) (hE : α ∈ E) (hα : p.top < α) : Cond b E where
  carrier := insert α p.carrier
  top := α
  subset := insert_subset hE p.subset
  le_top := by
    rintro x (rfl | hx)
    exacts [le_rfl, (p.le_top x hx).trans hα.le]
  gap ν := gap_insert p.le_top hα (p.gap ν)

theorem le_extend (p : Cond b E) {α : OmegaOne} (hE : α ∈ E) (hα : p.top < α) :
    p ≤ p.extend α hE hα :=
  ⟨hα.le, fun _ hx ↦ ⟨Or.inr, fun h ↦ h.resolve_left fun he ↦ (he ▸ hx).not_gt hα⟩⟩

variable (hE : ∀ α, ∃ δ ∈ E, α < δ)

include hE

/-- One can extend `d` into a dense set so that the new ordinals lie above the bound of `e`. -/
theorem exists_ext {D : Set (Cond b E)} (hD : IsCofinal D) (d e : Cond b E) :
    ∃ r ∈ D, d ≤ r ∧ d.top < r.top ∧ e.top < r.top ∧
      ∀ x ∈ r.carrier, x ≤ d.top ∨ e.top < x := by
  obtain ⟨α, hα, hlt⟩ := hE (max d.top e.top)
  have hd := (le_max_left _ _).trans_lt hlt
  obtain ⟨r, hr, hle⟩ := hD (d.extend α hα hd)
  refine ⟨r, hr, (d.le_extend hα hd).trans hle, hd.trans_le hle.1,
    ((le_max_right _ _).trans_lt hlt).trans_le hle.1, fun x hx ↦ ?_⟩
  by_cases hxα : x ≤ α
  · rcases (hle.2 x hxα).mpr hx with rfl | h
    · exact Or.inr ((le_max_right _ _).trans_lt hlt)
    · exact Or.inl (d.le_top x h)
  · exact Or.inr (((le_max_right _ _).trans_lt hlt).trans (not_le.mp hxα))

omit hE

/-- A chosen extension as in `exists_ext`. -/
noncomputable def ext (D : Set (Cond b E)) (d e : Cond b E) : Cond b E := by
  classical
  exact if h : ∃ r ∈ D, d ≤ r ∧ d.top < r.top ∧ e.top < r.top ∧
      ∀ x ∈ r.carrier, x ≤ d.top ∨ e.top < x
    then h.choose else d

include hE in
theorem ext_spec {D : Set (Cond b E)} (hD : IsCofinal D) (d e : Cond b E) :
    ext D d e ∈ D ∧ d ≤ ext D d e ∧ d.top < (ext D d e).top ∧
      e.top < (ext D d e).top ∧ ∀ x ∈ (ext D d e).carrier, x ≤ d.top ∨ e.top < x := by
  have h := exists_ext hE hD d e
  rw [ext, dite_eq_left h]
  exact h.choose_spec

/-- One step of closing a set of conditions under chosen extensions. -/
noncomputable def step (L : List (Set (Cond b E))) (S : Set (Cond b E)) : Set (Cond b E) :=
  S ∪ ⋃ D ∈ {D | D ∈ L}, image2 (ext D) S S

theorem step_mono {L L' : List (Set (Cond b E))} (hL : ∀ D ∈ L, D ∈ L') {S S' : Set (Cond b E)}
    (hS : S ⊆ S') : step L S ⊆ step L' S' :=
  union_subset_union hS (biUnion_mono hL fun _ _ ↦ image2_subset hS hS)

theorem countable_step (L : List (Set (Cond b E))) {S : Set (Cond b E)} (hS : S.Countable) :
    (step L S).Countable :=
  hS.union (L.finite_toSet.countable.biUnion fun _ _ ↦ hS.image2 hS _)

/-- The strategy in the properness game. -/
noncomputable def answer (p : Cond b E) (L : List (Set (Cond b E))) : Set (Cond b E) :=
  (step L)^[L.length] {p}

theorem countable_answer (p : Cond b E) (L : List (Set (Cond b E))) : (answer p L).Countable := by
  suffices ∀ n, ((step L)^[n] {p}).Countable from this _
  intro n
  induction n with
  | zero => exact countable_singleton p
  | succ n ih => rw [iterate_succ_apply']; exact countable_step L ih

/-- The conditions named by the strategy in the course of a play. -/
noncomputable def play (p : Cond b E) (D : ℕ → Set (Cond b E)) : Set (Cond b E) :=
  ⋃ k, answer p ((List.range (k + 1)).map D)

theorem iterate_mono {L L' : List (Set (Cond b E))} (hL : ∀ D ∈ L, D ∈ L') (S : Set (Cond b E))
    (n : ℕ) : (step L)^[n] S ⊆ (step L')^[n] S := by
  induction n with
  | zero => exact Subset.rfl
  | succ n ih => rw [iterate_succ_apply', iterate_succ_apply']; exact step_mono hL ih

theorem range_subset (D : ℕ → Set (Cond b E)) {k l : ℕ} (h : k ≤ l) :
    ∀ A ∈ (List.range (k + 1)).map D, A ∈ (List.range (l + 1)).map D := by
  intro A hA
  obtain ⟨i, hi, rfl⟩ := List.mem_map.mp hA
  exact List.mem_map.mpr ⟨i, List.mem_range.mpr (by have := List.mem_range.mp hi; omega), rfl⟩

theorem step_answer_subset (p : Cond b E) (D : ℕ → Set (Cond b E)) (k : ℕ) :
    step ((List.range (k + 1)).map D) (answer p ((List.range (k + 1)).map D)) ⊆
      answer p ((List.range (k + 1 + 1)).map D) := by
  have h := iterate_mono (range_subset D k.le_succ) {p} (k + 2)
  rw [iterate_succ_apply'] at h
  unfold answer
  simpa only [List.length_map, List.length_range] using h

theorem answer_mono (p : Cond b E) (D : ℕ → Set (Cond b E)) :
    Monotone fun k ↦ answer p ((List.range (k + 1)).map D) :=
  monotone_nat_of_le_succ fun k ↦ subset_union_left.trans (step_answer_subset p D k)

theorem mem_play (p : Cond b E) (D : ℕ → Set (Cond b E)) : p ∈ play p D :=
  mem_iUnion.mpr ⟨0, subset_union_left (mem_singleton p)⟩

theorem ext_mem_play {p : Cond b E} {D : ℕ → Set (Cond b E)} {d e : Cond b E}
    (hd : d ∈ play p D) (he : e ∈ play p D) (n : ℕ) : ext (D n) d e ∈ play p D := by
  obtain ⟨k, hk⟩ := mem_iUnion.mp hd
  obtain ⟨l, hl⟩ := mem_iUnion.mp he
  let m := max n (max k l)
  refine mem_iUnion.mpr ⟨m + 1, step_answer_subset p D m (Or.inr ?_)⟩
  refine mem_biUnion (x := D n) (List.mem_map.mpr ⟨n, List.mem_range.mpr ?_, rfl⟩) ?_
  · exact Nat.lt_succ_of_le (le_max_left _ _)
  · exact mem_image2_of_mem
      (answer_mono p D ((le_max_left _ _).trans (le_max_right _ _)) hk)
      (answer_mono p D ((le_max_right _ _).trans (le_max_right _ _)) hl)

theorem countable_play (p : Cond b E) (D : ℕ → Set (Cond b E)) : (play p D).Countable :=
  countable_iUnion fun _ ↦ countable_answer _ _

/-- The union of an increasing sequence of conditions, provided that it leaves gaps. -/
def limit (d : ℕ → Cond b E) (u : OmegaOne) (hu : ∀ n, (d n).top ≤ u)
    (h : ∀ ν, HasGap (⋃ n, (d n).carrier) (b ν)) : Cond b E where
  carrier := ⋃ n, (d n).carrier
  top := u
  subset := iUnion_subset fun n ↦ (d n).subset
  le_top x hx := by
    obtain ⟨n, hn⟩ := mem_iUnion.mp hx
    exact ((d n).le_top x hn).trans (hu n)
  gap := h

theorem mem_of_le_top {d : ℕ → Cond b E} (hd : Monotone d) {n : ℕ} {x : OmegaOne}
    (hx : x ∈ ⋃ n, (d n).carrier) (hle : x ≤ (d n).top) : x ∈ (d n).carrier := by
  obtain ⟨m, hm⟩ := mem_iUnion.mp hx
  rcases le_total m n with h | h
  · exact ((hd h).2 x ((d m).le_top x hm)).mp hm
  · exact ((hd h).2 x hle).mpr hm

/-- The forcing is proper when the number of sequences is less than `𝔟`. -/
theorem isProper (hE : ∀ α, ∃ δ ∈ E, α < δ) (hι : #ι < CardinalCharacteristics.boundingNumber) :
    IsProper (Cond b E) := by
  classical
  intro p
  refine ⟨answer p, countable_answer p, fun D hD ↦ ?_⟩
  obtain ⟨e, he⟩ := (countable_play p D).exists_eq_range ⟨p, mem_play p D⟩
  have hem (n) : e n ∈ play p D := he ▸ mem_range_self n
  have hidx (c : Cond b E) (hc : c ∈ play p D) : ∃ j, e j = c := by rwa [he] at hc
  -- the functions to be dominated
  let f (ν : ι) (k : ℕ) : ℕ :=
    if h : ∃ j i, (e k).top < b ν i ∧ b ν (i + 1) < (e j).top then h.choose else 0
  obtain ⟨g, hg⟩ := CardinalCharacteristics.isEventuallyBounded_of_cardinal_lt
    (F := range f) (Cardinal.mk_range_le.trans_lt hι)
  -- a condition whose bound is at least that of the first ones
  have hmax (n : ℕ) : ∃ t, ∀ i ≤ n, (e i).top ≤ (e t).top := by
    obtain ⟨t, -, ht⟩ := (Finset.range (n + 1)).exists_max_image (fun i ↦ (e i).top) ⟨0, by simp⟩
    exact ⟨t, fun i hi ↦ ht i (Finset.mem_range.mpr (Nat.lt_succ_of_le hi))⟩
  choose t ht using hmax
  let idx (c : Cond b E) : ℕ := if h : ∃ j, e j = c then h.choose else 0
  have hidx' {c : Cond b E} (hc : c ∈ play p D) : e (idx c) = c := by
    simp only [idx, dite_eq_left (hidx c hc)]
    exact (hidx c hc).choose_spec
  let G (c : Cond b E) : ℕ := max (g (idx c)) (idx c)
  let d : ℕ → Cond b E := fun n ↦ n.rec p fun n c ↦ ext (D n) c (e (t (G c)))
  have hds (n) : d (n + 1) = ext (D n) (d n) (e (t (G (d n)))) := rfl
  have hdm (n) : d n ∈ play p D := by
    induction n with
    | zero => exact mem_play p D
    | succ n ih => exact ext_mem_play ih (hem _) n
  have hspec (n) := ext_spec hE (hD n) (d n) (e (t (G (d n))))
  simp only [← hds] at hspec
  have hmono : Monotone d := monotone_nat_of_le_succ fun n ↦ (hspec n).2.1
  have htop : StrictMono fun n ↦ (d n).top := strictMono_nat_of_lt_succ fun n ↦ (hspec n).2.2.1
  have hinj : Injective fun n ↦ idx (d n) := fun m n h ↦ by
    apply htop.injective
    have h' : idx (d m) = idx (d n) := h
    change (d m).top = (d n).top
    rw [← hidx' (hdm m), ← hidx' (hdm n), h']
  have hlim : Tendsto (fun n ↦ idx (d n)) atTop atTop := by
    simpa only [Nat.cofinite_eq_atTop] using hinj.tendsto_cofinite
  -- elements above one stage lie above the bound chosen there
  have habove {n x} (hx : x ∈ ⋃ n, (d n).carrier) (h : (d n).top < x) :
      (e (t (G (d n)))).top < x := by
    by_cases hle : x ≤ (d (n + 1)).top
    · exact ((hspec n).2.2.2.2 x (mem_of_le_top (n := n + 1) hmono hx hle)).resolve_left h.not_ge
    · exact (hspec n).2.2.2.1.trans (not_le.mp hle)
  obtain ⟨u, hu⟩ := OmegaOne.bddAbove_of_countable (countable_range fun n ↦ (d n).top)
  have hu' (n) : (d n).top ≤ u := hu (mem_range_self n)
  have hgap (ν) : HasGap (⋃ n, (d n).carrier) (b ν) := by
    by_cases hA : ∀ k, ∃ j i, (e k).top < b ν i ∧ b ν (i + 1) < (e j).top
    · -- the dominating function finds a gap
      obtain ⟨n, hn⟩ := (hlim.eventually (hg _ (mem_range_self ν))).exists
      have hf : f ν (idx (d n)) = (hA (idx (d n))).choose := dite_eq_left (hA (idx (d n)))
      obtain ⟨i, h₁, h₂⟩ := (hA (idx (d n))).choose_spec
      rw [hidx' (hdm n)] at h₁
      refine ⟨i, fun x hx hix ↦ h₂.trans ?_⟩
      refine lt_of_le_of_lt ?_ (habove hx (h₁.trans hix))
      exact ht _ _ ((hf ▸ hn).trans (le_max_left _ _))
    push Not at hA
    obtain ⟨k, hk⟩ := hA
    by_cases hB : ∃ i, (e k).top < b ν i
    · obtain ⟨i, hi⟩ := hB
      refine ⟨i + 1, fun x hx hix ↦ ?_⟩
      obtain ⟨m, hm⟩ := mem_iUnion.mp hx
      have h₁ := hk (idx (d m)) i hi
      rw [hidx' (hdm m)] at h₁
      exact absurd (hix.trans_le ((d m).le_top x hm)) h₁.not_gt
    · push Not at hB
      obtain ⟨n, hn⟩ := (hlim.eventually (eventually_ge_atTop k)).exists
      have h₁ : (e k).top < (d (n + 1)).top :=
        (ht _ _ (hn.trans (le_max_right _ _))).trans_lt (hspec n).2.2.2.1
      obtain ⟨i, hi⟩ := (d (n + 1)).gap ν
      refine ⟨i, fun x hx hix ↦ ?_⟩
      by_cases hle : x ≤ (d (n + 1)).top
      · exact hi x (mem_of_le_top (n := n + 1) hmono hx hle) hix
      · exact ((hB _).trans_lt h₁).trans (not_le.mp hle)
  have hle (n) : d n ≤ limit d u hu' hgap :=
    ⟨hu' n, fun x hx ↦ ⟨fun h ↦ mem_iUnion.mpr ⟨n, h⟩, fun h ↦ mem_of_le_top hmono h hx⟩⟩
  exact ⟨limit d u hu' hgap, hle 0, fun n r hr ↦
    ⟨d (n + 1), ⟨(hspec n).1, hdm (n + 1)⟩, r, le_rfl, (hle (n + 1)).trans hr⟩⟩

end Cond

theorem mk_omegaOne : #OmegaOne = ℵ₁ := by
  change #(ω₁ : Ordinal.{0}).ToType = _
  rw [Cardinal.mk_toType, Ordinal.card_omega]

/-- Under the Proper Forcing Axiom, every unbounded set of countable ordinals has an unbounded
subset that leaves a gap in each of `ℵ₁` given sequences. -/
theorem exists_unbounded_hasGap (h : PFA) {ι : Type} (hι : #ι ≤ ℵ₁) (b : ι → ℕ → OmegaOne)
    {E : Set OmegaOne} (hE : ∀ α, ∃ δ ∈ E, α < δ) :
    ∃ D ⊆ E, (∀ α, ∃ δ ∈ D, α < δ) ∧ ∀ ν, HasGap D (b ν) := by
  have hb : ℵ₁ < CardinalCharacteristics.boundingNumber :=
    (CardinalCharacteristics.aleph_one_lt_pseudoIntersectionNumber_of_maAlephOne
      (martinsAxiomKappa_alephOne_of_pfa h)).trans_le
      CardinalCharacteristics.pseudoIntersectionNumber_le_boundingNumber
  let A (α : OmegaOne) : Set (Cond b E) := {p | ∃ x ∈ p.carrier, α < x}
  have hA (α) : IsCofinal (A α) := fun p ↦ by
    obtain ⟨δ, hδ, hlt⟩ := hE (max α p.top)
    exact ⟨p.extend δ hδ ((le_max_right _ _).trans_lt hlt),
      ⟨δ, mem_insert _ _, (le_max_left _ _).trans_lt hlt⟩, p.le_extend _ _⟩
  obtain ⟨G, ⟨-, hdir, -⟩, hG⟩ := pfa_iff_cofinal.mp h (Cond b E)
    (Cond.isProper hE (hι.trans_lt hb)) (range A) (by rintro _ ⟨α, rfl⟩; exact hA α)
    (Cardinal.mk_range_le.trans mk_omegaOne.le)
  have hmem {p : Cond b E} (hp : p ∈ G) {x} (hx : x ∈ ⋃ q ∈ G, q.carrier) (hle : x ≤ p.top) :
      x ∈ p.carrier := by
    obtain ⟨q, hq, hxq⟩ := mem_iUnion₂.mp hx
    obtain ⟨r, -, hpr, hqr⟩ := hdir p hp q hq
    exact (hpr.2 x hle).mpr ((hqr.2 x (q.le_top x hxq)).mp hxq)
  refine ⟨⋃ p ∈ G, p.carrier, iUnion₂_subset fun p _ ↦ p.subset, fun α ↦ ?_, fun ν ↦ ?_⟩
  · obtain ⟨p, hp, x, hx, hlt⟩ := hG _ (mem_range_self α)
    exact ⟨x, mem_biUnion hp hx, hlt⟩
  · obtain ⟨u, hu⟩ := OmegaOne.bddAbove_of_countable (countable_range (b ν))
    obtain ⟨p, hp, y, hy, hlt⟩ := hG _ (mem_range_self u)
    obtain ⟨i, hi⟩ := p.gap ν
    refine ⟨i, fun x hx hix ↦ ?_⟩
    by_cases hle : x ≤ p.top
    · exact hi x (hmem hp hx hle) hix
    · exact ((hu (mem_range_self _)).trans_lt (hlt.trans_le (p.le_top y hy))).trans
        (not_le.mp hle)

end TopologyByExample.OpenProblems.Resolved.ClubGaps
