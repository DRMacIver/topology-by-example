/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import Mathlib.Data.Nat.Pairing
public import Mathlib.Data.Set.Finite.Lattice
public import Mathlib.Data.Finset.Card
import Mathlib.Data.Finset.Prod
import Mathlib.Data.Set.Card
import Mathlib.Order.WellFounded
import Mathlib.Order.Preorder.Finite
import Mathlib.Tactic.Linarith

/-!
# Martin's axiom from centred subsets: the finite combinatorics

Todorčević and Veličković proved that Martin's axiom at `ℵ₁` holds if every uncountable subset
of a ccc poset has an uncountable centred subset. This file contains the parts of a proof which
do not mention countability. They are stated for arbitrary index types, so that they can be used
both in the universe and for the sets of a transitive model.

* `TraceGood` describes the finite sets of a complex which gives, for sets `R β` of natural
  numbers with the finite intersection property at every `i`, one choice of values serving all
  `β` in an infinite set (`TraceGood.exists_common`). It simplifies the poset of Theorem 1.3 of
  the paper.
* `LabelGood` describes the finite sets of a complex which gives a cover of a poset by
  countably many centred sets (`LabelGood.centred`). It simplifies the poset of Theorem 2.5.
* `exists_mem_next` and `exists_eventually_mem` are the two halves of a direct proof of Bell's
  theorem from the diagonal choice given by the first complex.

## References

* S. Todorčević, B. Veličković, *Martin's axiom and partitions*, Compositio Math. 63 (1987),
  391–408.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public section

namespace TopologyByExample.CccPrecaliber

/-! ### Common values for sets of natural numbers -/

section Trace

variable {E : Type*} {R : E → Set ℕ}

/-- The sets `R x` for `x ∈ S` differ below `k`. -/
def Separated (R : E → Set ℕ) (k : ℕ) (S : Finset E) : Prop :=
  ∀ x ∈ S, ∀ y ∈ S, x ≠ y → ∃ m < k, ¬ (m ∈ R x ↔ m ∈ R y)

/-- If at least `i + 2` members of `F` are separated below `k`, all members of `F` have a common
value at `i` whose code is less than `k`. -/
def TraceGood (R : E → Set ℕ) (F : Finset E) : Prop :=
  ∀ k i, (∃ S ⊆ F, i + 2 ≤ S.card ∧ Separated R k S) →
    ∃ v, Nat.pair i v < k ∧ ∀ β ∈ F, Nat.pair i v ∈ R β

theorem TraceGood.mono {F G : Finset E} (hG : TraceGood R G) (h : F ⊆ G) : TraceGood R F :=
  fun k i ⟨S, hS, hc, hs⟩ ↦
    let ⟨v, hv, hb⟩ := hG k i ⟨S, hS.trans h, hc, hs⟩
    ⟨v, hv, fun β hβ ↦ hb β (h hβ)⟩

theorem traceGood_singleton (x : E) : TraceGood R {x} := by
  rintro k i ⟨S, hS, hc, -⟩
  have := Finset.card_le_card hS
  simp only [Finset.card_singleton] at this
  omega

/-- Two members of the complex with the same traces have their union in it. -/
theorem TraceGood.union [DecidableEq E] {F G : Finset E} {n : ℕ} (hF : TraceGood R F)
    (hnF : ∀ i ≤ 2 * F.card, ∃ v, Nat.pair i v < n ∧ ∀ β ∈ F, Nat.pair i v ∈ R β)
    (hnG : ∀ i ≤ 2 * G.card, ∃ v, Nat.pair i v < n ∧ ∀ β ∈ G, Nat.pair i v ∈ R β)
    (hFG : ∀ β ∈ F, ∃ γ ∈ G, ∀ m < n, m ∈ R β ↔ m ∈ R γ)
    (hGF : ∀ γ ∈ G, ∃ β ∈ F, ∀ m < n, m ∈ R γ ↔ m ∈ R β) : TraceGood R (F ∪ G) := by
  rintro k i ⟨S, hS, hc, hs⟩
  have fromF {c : ℕ} (hc : c < n) (h : ∀ β ∈ F, c ∈ R β) : ∀ β ∈ F ∪ G, c ∈ R β := by
    intro β hβ
    rcases Finset.mem_union.mp hβ with hβ | hβ
    · exact h β hβ
    · obtain ⟨γ, hγ, he⟩ := hGF β hβ
      exact (he c hc).mpr (h γ hγ)
  have fromG {c : ℕ} (hc : c < n) (h : ∀ β ∈ G, c ∈ R β) : ∀ β ∈ F ∪ G, c ∈ R β := by
    intro β hβ
    rcases Finset.mem_union.mp hβ with hβ | hβ
    · obtain ⟨γ, hγ, he⟩ := hFG β hβ
      exact (he c hc).mpr (h γ hγ)
    · exact h β hβ
  rcases le_or_gt k n with hk | hk
  · have hrep : ∀ x : E, ∃ y, x ∈ S → y ∈ F ∧ ∀ m < n, m ∈ R x ↔ m ∈ R y := by
      intro x
      by_cases hx : x ∈ S
      · rcases Finset.mem_union.mp (hS hx) with h | h
        · exact ⟨x, fun _ ↦ ⟨h, fun _ _ ↦ Iff.rfl⟩⟩
        · obtain ⟨y, hy, he⟩ := hGF x h
          exact ⟨y, fun _ ↦ ⟨hy, he⟩⟩
      · exact ⟨x, fun h ↦ (hx h).elim⟩
    choose f hf using hrep
    have hsep (x : E) (hx : x ∈ S) (y : E) (hy : y ∈ S) (hne : x ≠ y) :
        ∃ m < k, ¬ (m ∈ R (f x) ↔ m ∈ R (f y)) := by
      obtain ⟨m, hm, h⟩ := hs x hx y hy hne
      exact ⟨m, hm, by rwa [← (hf x hx).2 m (hm.trans_le hk), ← (hf y hy).2 m (hm.trans_le hk)]⟩
    have hinj : Set.InjOn f S := fun x hx y hy hxy ↦ by
      by_contra hne
      obtain ⟨m, -, h⟩ := hsep x hx y hy hne
      exact h (by rw [hxy])
    obtain ⟨v, hv, h⟩ := hF k i ⟨S.image f, Finset.image_subset_iff.mpr fun x hx ↦ (hf x hx).1,
      by rwa [Finset.card_image_of_injOn hinj], by
        intro x' hx' y' hy' hne
        obtain ⟨x, hx, rfl⟩ := Finset.mem_image.mp hx'
        obtain ⟨y, hy, rfl⟩ := Finset.mem_image.mp hy'
        exact hsep x hx y hy fun h ↦ hne (by rw [h])⟩
    exact ⟨v, hv, fromF (hv.trans_le hk) h⟩
  · have hcard := (Finset.card_le_card hS).trans (Finset.card_union_le F G)
    rcases le_total F.card G.card with h | h
    · obtain ⟨v, hv, hb⟩ := hnG i (by omega)
      exact ⟨v, hv.trans hk, fromG hv hb⟩
    · obtain ⟨v, hv, hb⟩ := hnF i (by omega)
      exact ⟨v, hv.trans hk, fromF hv hb⟩

/-- Finitely many different sets of natural numbers are separated below some number. -/
theorem exists_separated (S : Finset E) (h : Set.InjOn R S) : ∃ k, Separated R k S := by
  classical
  have h1 : ∀ p : E × E, ∃ m, p.1 ∈ S → p.2 ∈ S → p.1 ≠ p.2 → ¬ (m ∈ R p.1 ↔ m ∈ R p.2) := by
    intro p
    by_contra! hno
    obtain ⟨h1, h2, h3, -⟩ := hno 0
    exact h3 (h h1 h2 (Set.ext fun m ↦ (hno m).2.2.2))
  choose f hf using h1
  refine ⟨(S ×ˢ S).sup f + 1, fun x hx y hy hne ↦ ⟨f (x, y), ?_, hf (x, y) hx hy hne⟩⟩
  exact Nat.lt_succ_of_le (Finset.le_sup (f := f) (Finset.mk_mem_product hx hy))

/-- A set all of whose finite subsets belong to the complex has common values. -/
theorem TraceGood.exists_common {X : Set E} (hX : ∀ F : Finset E, (F : Set E) ⊆ X → TraceGood R F)
    (hfin : ∀ F : Finset E, (F : Set E) ⊆ X → ∀ i, ∃ v, ∀ β ∈ F, Nat.pair i v ∈ R β) (i : ℕ) :
    ∃ v, ∀ β ∈ X, Nat.pair i v ∈ R β := by
  classical
  by_cases hf : (R '' X).Finite ∧ (R '' X).ncard ≤ i + 1
  · obtain ⟨T, hT, he⟩ := (Set.exists_subset_bijOn X R)
    have hTf : T.Finite := Set.Finite.of_finite_image (he.image_eq ▸ hf.1) he.injOn
    obtain ⟨v, hv⟩ := hfin hTf.toFinset (by simpa using hT) i
    refine ⟨v, fun β hβ ↦ ?_⟩
    obtain ⟨γ, hγ, h⟩ := he.surjOn (Set.mem_image_of_mem R hβ)
    exact h ▸ hv γ (by simpa using hγ)
  · obtain ⟨S, hS, hinj, hc⟩ : ∃ S : Finset E,
        (S : Set E) ⊆ X ∧ Set.InjOn R S ∧ i + 2 ≤ S.card := by
      obtain ⟨T, hT, he⟩ := (Set.exists_subset_bijOn X R)
      by_cases hTf : T.Finite
      · refine ⟨hTf.toFinset, by simpa using hT, by simpa using he.injOn, ?_⟩
        have h1 : (R '' X).Finite := he.image_eq ▸ hTf.image R
        have h2 : ¬ (R '' X).ncard ≤ i + 1 := fun h ↦ hf ⟨h1, h⟩
        rw [← he.image_eq, Set.InjOn.ncard_image he.injOn, Set.ncard_eq_toFinset_card T hTf] at h2
        omega
      · obtain ⟨S, hS, hc⟩ := Set.Infinite.exists_subset_card_eq hTf (i + 2)
        exact ⟨S, hS.trans hT, he.injOn.mono hS, hc.ge⟩
    obtain ⟨k, hk⟩ := exists_separated S hinj
    by_contra! hno
    choose b hb hbR using hno
    obtain ⟨v, hv, h⟩ := hX (S ∪ (Finset.range k).image b) (by
      rw [Finset.coe_union, Finset.coe_image]
      exact Set.union_subset hS (Set.image_subset_iff.mpr fun v _ ↦ hb v)) k i
        ⟨S, Finset.subset_union_left, hc, hk⟩
    exact hbR v (h _ (Finset.mem_union_right _ (Finset.mem_image_of_mem b
      (Finset.mem_range.mpr ((Nat.right_le_pair i v).trans_lt hv)))))

end Trace

/-! ### Labels for the members of a poset -/

section Label

variable {E P : Type*} {lt : E → E → Prop} {e : E → E → ℕ} {r : E → Set ℕ} {g : E → ℕ → P → Prop}
  {Q : Set P} {le : P → P → Prop}

/-- The conditions with label `(n, s, j)`: those with number `j` in the enumeration of some
`β ∈ F` such that `s` is the trace of `r β` on `n` and `n` is the value `e β α` for some smaller
`α ∈ F`. -/
def labelled (lt : E → E → Prop) (e : E → E → ℕ) (r : E → Set ℕ) (g : E → ℕ → P → Prop) (F : Set E)
    (n : ℕ) (s : Finset ℕ) (j : ℕ) : Set P :=
  {p | ∃ β ∈ F, (∃ α ∈ F, lt α β ∧ e β α = n) ∧ (∀ m, m ∈ s ↔ m < n ∧ m ∈ r β) ∧ g β j p}

theorem labelled_mono {F G : Set E} (h : F ⊆ G) (n : ℕ) (s : Finset ℕ) (j : ℕ) :
    labelled lt e r g F n s j ⊆ labelled lt e r g G n s j :=
  fun _ ⟨β, hβ, ⟨α, hα, h1⟩, h2⟩ ↦ ⟨β, h hβ, ⟨α, h hα, h1⟩, h2⟩

/-- Conditions with the same label have a common lower bound in `Q`. -/
def LabelGood (lt : E → E → Prop) (e : E → E → ℕ) (r : E → Set ℕ) (g : E → ℕ → P → Prop) (Q : Set P)
    (le : P → P → Prop) (F : Set E) : Prop :=
  ∀ n s j, j ≤ n → ∃ u ∈ Q, ∀ p ∈ labelled lt e r g F n s j, le u p

theorem LabelGood.mono {F G : Set E} (hG : LabelGood lt e r g Q le G) (h : F ⊆ G) :
    LabelGood lt e r g Q le F := fun n s j hj ↦
  let ⟨u, hu, hb⟩ := hG n s j hj
  ⟨u, hu, fun p hp ↦ hb p (labelled_mono h n s j hp)⟩

theorem labelGood_singleton (hQ : Q.Nonempty) (hlt : ∀ x, ¬ lt x x) (x : E) :
    LabelGood lt e r g Q le {x} := by
  intro n s j _
  obtain ⟨u, hu⟩ := hQ
  refine ⟨u, hu, ?_⟩
  rintro p ⟨β, rfl, ⟨α, rfl, h, -⟩, -⟩
  exact (hlt _ h).elim

/-- The amalgamation of two members of the complex. -/
theorem LabelGood.union {F G : Set E} {N : ℕ} (hg : ∀ β j p q, g β j p → g β j q → p = q)
    (hgQ : ∀ β j p, g β j p → p ∈ Q) (hQ : Q.Nonempty) (hle : ∀ p ∈ Q, le p p)
    (heF : ∀ α ∈ F, ∀ β ∈ F, lt α β → e β α ≤ N) (heG : ∀ α ∈ G, ∀ β ∈ G, lt α β → e β α ≤ N)
    (hr : ∀ β ∈ G, ∀ γ ∈ G, (∀ m < N, m ∈ r β ↔ m ∈ r γ) → β = γ)
    (hmix : ∀ α ∈ F ∪ G, ∀ β ∈ F ∪ G, lt α β → (α ∈ F ∧ β ∈ F) ∨ (α ∈ G ∧ β ∈ G) ∨
      (β ∈ G ∧ N < e β α))
    (hub : ∀ n ≤ N, ∀ s j, j ≤ n → (∀ m ∈ s, m < n) → ∃ u ∈ Q,
      ∀ p ∈ labelled lt e r g F n s j ∪ labelled lt e r g G n s j, le u p) :
    LabelGood lt e r g Q le (F ∪ G) := by
  intro n s j hj
  rcases le_or_gt n N with hn | hn
  · by_cases hs : ∀ m ∈ s, m < n
    · obtain ⟨u, hu, h⟩ := hub n hn s j hj hs
      refine ⟨u, hu, ?_⟩
      rintro p ⟨β, hβ, ⟨α, hα, hlt, he⟩, hp⟩
      rcases hmix α hα β hβ hlt with ⟨h1, h2⟩ | ⟨h1, h2⟩ | ⟨-, h1⟩
      · exact h p (.inl ⟨β, h2, ⟨α, h1, hlt, he⟩, hp⟩)
      · exact h p (.inr ⟨β, h2, ⟨α, h1, hlt, he⟩, hp⟩)
      · omega
    · obtain ⟨u, hu⟩ := hQ
      refine ⟨u, hu, ?_⟩
      rintro p ⟨β, -, -, h, -⟩
      exact (hs fun m hm ↦ ((h m).mp hm).1).elim
  · by_cases hne : (labelled lt e r g (F ∪ G) n s j).Nonempty
    · obtain ⟨p, hp⟩ := hne
      have key {q : P} (hq : q ∈ labelled lt e r g (F ∪ G) n s j) :
          ∃ β ∈ G, (∀ m, m ∈ s ↔ m < n ∧ m ∈ r β) ∧ g β j q := by
        obtain ⟨β, hβ, ⟨α, hα, hlt, he⟩, h1, h2⟩ := hq
        rcases hmix α hα β hβ hlt with ⟨h3, h4⟩ | ⟨h3, h4⟩ | ⟨h3, -⟩
        · have := heF α h3 β h4 hlt
          omega
        · have := heG α h3 β h4 hlt
          omega
        · exact ⟨β, h3, h1, h2⟩
      obtain ⟨β, hβ, hs, hp'⟩ := key hp
      refine ⟨p, hgQ _ _ _ hp', fun q hq ↦ ?_⟩
      obtain ⟨γ, hγ, hs', hq'⟩ := key hq
      obtain rfl : β = γ := hr β hβ γ hγ fun m hm ↦ by
        have h1 := hs m
        have h2 := hs' m
        have h3 : m < n := hm.trans hn
        simp only [h3, true_and] at h1 h2
        exact h1.symm.trans h2
      exact hg _ _ _ _ hp' hq' ▸ hle p (hgQ _ _ _ hp')
    · obtain ⟨u, hu⟩ := hQ
      exact ⟨u, hu, fun p hp ↦ (hne ⟨p, hp⟩).elim⟩

/-- If all finite subsets of `X` belong to the complex, every label is given to a centred set of
conditions. -/
theorem LabelGood.centred {X : Set E}
    (hX : ∀ F : Finset E, (F : Set E) ⊆ X → LabelGood lt e r g Q le F) {n : ℕ} {s : Finset ℕ}
    {j : ℕ} (hj : j ≤ n) (T : Finset P) (hT : (T : Set P) ⊆ labelled lt e r g X n s j) :
    ∃ u ∈ Q, ∀ p ∈ T, le u p := by
  classical
  have h : ∀ p : T, ∃ x : E × E, x.1 ∈ X ∧ x.2 ∈ X ∧ lt x.2 x.1 ∧ e x.1 x.2 = n ∧
      (∀ m, m ∈ s ↔ m < n ∧ m ∈ r x.1) ∧ g x.1 j p := by
    intro p
    obtain ⟨β, hβ, ⟨α, hα, h1, h2⟩, h3, h4⟩ := hT p.property
    exact ⟨(β, α), hβ, hα, h1, h2, h3, h4⟩
  choose f h1 h2 h3 h4 h5 h6 using h
  let F : Finset E := Finset.univ.image (fun p ↦ (f p).1) ∪ Finset.univ.image fun p ↦ (f p).2
  have hF : (F : Set E) ⊆ X := by
    intro x hx
    rcases Finset.mem_union.mp hx with hx | hx
    · obtain ⟨p, -, rfl⟩ := Finset.mem_image.mp hx
      exact h1 p
    · obtain ⟨p, -, rfl⟩ := Finset.mem_image.mp hx
      exact h2 p
  obtain ⟨u, hu, hb⟩ := hX F hF n s j hj
  refine ⟨u, hu, fun p hp ↦ hb p ?_⟩
  exact ⟨(f ⟨p, hp⟩).1, Finset.mem_union_left _ (Finset.mem_image_of_mem _ (Finset.mem_univ _)),
    ⟨(f ⟨p, hp⟩).2, Finset.mem_union_right _ (Finset.mem_image_of_mem _ (Finset.mem_univ _)),
      h3 _, h4 _⟩, h5 _, h6 ⟨p, hp⟩⟩

end Label

/-! ### Bell's theorem from a diagonal choice -/

section Bell

variable {I P : Type*} {C : ℕ → Set P} {D : I → Set P} {Q : Set P} {le wlt : P → P → Prop}

/-- The conditions belonging to all the sets `C k` recorded in the history `s` at places `l` with
`i ≤ l < m`. A finite sequence `k` is recorded by the codes of the pairs `(l, k l)`. -/
def kept (C : ℕ → Set P) (i m : ℕ) (s : Finset ℕ) : Set P :=
  {p | ∀ l k, i ≤ l → l < m → Nat.pair l k ∈ s → p ∈ C k}

/-- The condition of `D` chosen after the history `s` of length `m`: the least one belonging to
the longest possible final part of the history. -/
def Pick (C : ℕ → Set P) (D : Set P) (wlt : P → P → Prop) (m : ℕ) (s : Finset ℕ) (p : P) : Prop :=
  ∃ i < m, (∃ l k, l + 1 = m ∧ Nat.pair l k ∈ s) ∧ (p ∈ D ∧ p ∈ kept C i m s) ∧
    (∀ i' < i, ∀ q, q ∈ D → q ∉ kept C i' m s) ∧ ∀ q, q ∈ D → q ∈ kept C i m s → ¬ wlt q p

/-- The good successors of a history for the set `D`. -/
def Next (C : ℕ → Set P) (D : Set P) (wlt : P → P → Prop) (m : ℕ) (s : Finset ℕ) (k : ℕ) : Prop :=
  (∃ p, p ∈ D ∧ p ∈ C k) ∧ ∀ p, Pick C D wlt m s p → p ∈ C k

/-- Finitely many dense open sets have a common good successor. -/
theorem exists_mem_next (hC : ∀ k, ∀ T : Finset P, (T : Set P) ⊆ C k → ∃ u ∈ Q, ∀ p ∈ T, le u p)
    (hw : ∀ k p q, p ∈ C k → le p q → q ∈ C k) (hcov : ∀ p ∈ Q, ∃ k, p ∈ C k)
    (htri : ∀ p ∈ Q, ∀ q ∈ Q, wlt p q ∨ p = q ∨ wlt q p) (hQ : Q.Nonempty)
    (htrans : ∀ p q r, le p q → le q r → le p r)
    (hDQ : ∀ ξ, D ξ ⊆ Q) (hdense : ∀ ξ, ∀ p ∈ Q, ∃ q ∈ D ξ, le q p)
    (hopen : ∀ ξ p q, p ∈ D ξ → q ∈ Q → le q p → q ∈ D ξ) (m : ℕ) (s : Finset ℕ)
    (J : Finset I) : ∃ k, ∀ ξ ∈ J, Next C (D ξ) wlt m s k := by
  classical
  have hext : ∀ J : Finset I, ∀ u ∈ Q, ∃ v ∈ Q, le v u ∧ ∀ ξ ∈ J, v ∈ D ξ := by
    intro J
    induction J using Finset.induction_on with
    | empty =>
      intro u hu
      obtain ⟨k, hk⟩ := hcov u hu
      obtain ⟨v, hv, h⟩ := hC k {u} (by simpa using hk)
      exact ⟨v, hv, h u (by simp), by simp⟩
    | insert ξ J _ ih =>
      intro u hu
      obtain ⟨v, hv, hvu, h⟩ := ih u hu
      obtain ⟨w, hw, hwv⟩ := hdense ξ v hv
      refine ⟨w, hDQ _ hw, htrans _ _ _ hwv hvu, fun η hη ↦ ?_⟩
      rcases Finset.mem_insert.mp hη with rfl | hη
      · exact hw
      · exact hopen η v w (h η hη) (hDQ _ hw) hwv
  have huniq : ∀ ξ p q, Pick C (D ξ) wlt m s p → Pick C (D ξ) wlt m s q → p = q := by
    rintro ξ p q ⟨i, -, -, hp, hi, hp'⟩ ⟨i', -, -, hq, hi', hq'⟩
    have : i = i' := by
      rcases lt_trichotomy i i' with h | h | h
      · exact (hi' i h p hp.1 hp.2).elim
      · exact h
      · exact (hi i' h q hq.1 hq.2).elim
    subst this
    rcases htri p (hDQ _ hp.1) q (hDQ _ hq.1) with h | h | h
    · exact (hq' p hp.1 hp.2 h).elim
    · exact h
    · exact (hp' q hq.1 hq.2 h).elim
  obtain ⟨u, hu, hub⟩ : ∃ u ∈ Q, ∀ ξ ∈ J, ∀ p, Pick C (D ξ) wlt m s p → le u p := by
    by_cases hl : ∃ l k, l + 1 = m ∧ Nat.pair l k ∈ s
    · obtain ⟨l, k, rfl, hk⟩ := hl
      let T : Set P := {p | ∃ ξ ∈ J, Pick C (D ξ) wlt (l + 1) s p}
      have hT : T.Finite := by
        have : T = ⋃ ξ ∈ J, {p | Pick C (D ξ) wlt (l + 1) s p} := by
          ext p
          simp [T]
        rw [this]
        exact J.finite_toSet.biUnion fun ξ _ ↦ Set.Subsingleton.finite fun p hp q hq ↦
          huniq ξ p q hp hq
      obtain ⟨u, hu, h⟩ := hC k hT.toFinset (by
        intro p hp
        obtain ⟨ξ, -, i, hi, -, hp, -⟩ := hT.mem_toFinset.mp hp
        exact hp.2 l k (Nat.le_of_lt_succ hi) l.lt_succ_self hk)
      exact ⟨u, hu, fun ξ hξ p hp ↦ h p (hT.mem_toFinset.mpr ⟨ξ, hξ, hp⟩)⟩
    · obtain ⟨u, hu⟩ := hQ
      exact ⟨u, hu, fun ξ _ p ⟨_, _, h, _⟩ ↦ (hl h).elim⟩
  obtain ⟨v, hv, hvu, hvD⟩ := hext J u hu
  obtain ⟨k, hk⟩ := hcov v hv
  exact ⟨k, fun ξ hξ ↦ ⟨⟨v, hvD ξ hξ, hk⟩, fun p hp ↦ hw k v p hk
    (htrans _ _ _ hvu (hub ξ hξ p hp))⟩⟩

/-- Along a sequence of good successors, one member of the dense set belongs to all but finitely
many of the sets `C k`. -/
theorem exists_eventually_mem {A : Set P} (hwf : WellFounded wlt) {k : ℕ → ℕ} {s : ℕ → Finset ℕ}
    (hs : ∀ m c, c ∈ s m ↔ ∃ l < m, c = Nat.pair l (k l)) {j : ℕ}
    (hk : ∀ m ≥ j, Next C A wlt m (s m) (k m)) : ∃ p ∈ A, ∃ m₀, ∀ m ≥ m₀, p ∈ C (k m) := by
  classical
  have hkept (i m : ℕ) (p : P) : p ∈ kept C i m (s m) ↔ ∀ l, i ≤ l → l < m → p ∈ C (k l) := by
    refine ⟨fun h l hi hl ↦ h l (k l) hi hl ((hs _ _).mpr ⟨l, hl, rfl⟩), fun h l k' hi hl hm ↦ ?_⟩
    obtain ⟨l', -, he⟩ := (hs _ _).mp hm
    obtain ⟨rfl, rfl⟩ := Nat.pair_eq_pair.mp he
    exact h l hi hl
  let Ex (m i : ℕ) : Prop := ∃ p ∈ A, ∀ l, i ≤ l → l < m → p ∈ C (k l)
  have hex (m : ℕ) (hm : j < m) : ∃ i, i < m ∧ Ex m i := by
    obtain ⟨m, rfl⟩ : ∃ n, m = n + 1 := ⟨m - 1, by omega⟩
    obtain ⟨p, hp, hpk⟩ := (hk m (by omega)).1
    exact ⟨m, m.lt_succ_self, p, hp, fun l h1 h2 ↦ by
      obtain rfl : l = m := by omega
      exact hpk⟩
  -- a minimal starting point over all lengths
  obtain ⟨i, ⟨m₁, hm₁, him₁, hi⟩, hmin⟩ : ∃ i, (∃ m, j < m ∧ i < m ∧ Ex m i) ∧
      ∀ i' < i, ¬ ∃ m, j < m ∧ i' < m ∧ Ex m i' := by
    have h : ∃ i, ∃ m, j < m ∧ i < m ∧ Ex m i :=
      let ⟨i, h⟩ := hex (j + 1) j.lt_succ_self
      ⟨i, j + 1, j.lt_succ_self, h⟩
    exact ⟨Nat.find h, Nat.find_spec h, fun i' hi' ↦ Nat.find_min h hi'⟩
  -- the least condition available from there
  obtain ⟨p, ⟨hpA, hp⟩, hpmin⟩ : ∃ p, (p ∈ A ∧ ∀ l, i ≤ l → l < m₁ → p ∈ C (k l)) ∧
      ∀ q, q ∈ A → (∀ l, i ≤ l → l < m₁ → q ∈ C (k l)) → ¬ wlt q p := by
    obtain ⟨p, hp, h⟩ := hwf.has_min {p | p ∈ A ∧ ∀ l, i ≤ l → l < m₁ → p ∈ C (k l)}
      (let ⟨p, h1, h2⟩ := hi; ⟨p, h1, h2⟩)
    exact ⟨p, hp, fun q h1 h2 ↦ h q ⟨h1, h2⟩⟩
  have hall : ∀ m ≥ m₁, ∀ l, i ≤ l → l < m → p ∈ C (k l) := by
    intro m hm
    induction m, hm using Nat.le_induction with
    | base => exact hp
    | succ m hm ih =>
      have hpick : Pick C A wlt m (s m) p := by
        refine ⟨i, by omega, ⟨m - 1, k (m - 1), by omega, (hs _ _).mpr ⟨m - 1, by omega, rfl⟩⟩,
          ⟨hpA, (hkept _ _ _).mpr ih⟩, fun i' hi' q hq hq' ↦ hmin i' hi' ⟨m, by omega, by omega,
            q, hq, (hkept _ _ _).mp hq'⟩, fun q hq hq' ↦ hpmin q hq fun l h1 h2 ↦
              (hkept _ _ _).mp hq' l h1 (h2.trans_le hm)⟩
      intro l h1 h2
      rcases Nat.lt_succ_iff_lt_or_eq.mp h2 with h2 | rfl
      · exact ih l h1 h2
      · exact (hk l (by omega)).2 p hpick
  exact ⟨p, hpA, m₁, fun m hm ↦ hall (m + 1) (by omega) m (by omega) (by omega)⟩

end Bell

end TopologyByExample.CccPrecaliber
