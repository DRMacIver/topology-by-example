/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.OpenProblems.PorterWoodsMonkSetTheory
public import TopologyByExample.Spaces.OmegaOne

/-!
# TBE-OP-1251: Knaster's property for all ccc posets implies `𝔟 > ℵ₁`

We prove
`TopologyByExample.OpenProblems.PorterWoodsMonkSetTheory.PropertyKImpliesBoundingGtAlephOne`:
if every ccc poset has Knaster's property `K₂`, then `ℵ₁ < 𝔟`. This is a result of Todorčević
(1986): if `𝔟 = ℵ₁`, there is a ccc poset (indeed a productively ccc one) without property `K₂`.

## Proof

Suppose `𝔟 ≤ ℵ₁`. From an unbounded family of size at most `ℵ₁` we build, by recursion along
`ω₁`, a *scale* `f : ω₁ → ℕ → ℕ` (`IsScale`): every `f α` is monotone, `α < β` implies
`f α n < f β n` for all large `n`, and no function eventually dominates every `f α`.

The poset `FreePoset f` consists of the finite sets of indices whose functions are pairwise
incomparable in the pointwise order, ordered by inclusion.

* It does not have property `K₂` (`not_hasPropertyK`): an uncountable pairwise compatible family of
  singletons would be an uncountable set of pairwise incomparable functions, but every uncountable
  set of indices contains `α < β` with `f α ≤ f β` everywhere (`IsScale.exists_le`). To find them,
  take `γ` above representatives of every finite initial pattern, a coordinate `n₁` and a pattern
  of length `n₁` above which the values at `n₁` are unbounded, an `α < γ` with that pattern, and
  then a `β` with the pattern and a very large value at `n₁`.
* It is ccc (`ccc`): after a Δ-system reduction and fixing the initial patterns of the conditions,
  a countable set of representatives and a condition `δ` above them give a representative `β`
  whose functions exceed the corresponding functions of `δ` at a common coordinate, so that `β`
  and `δ` are compatible.

The argument specialises Lemmas 13 and 16 and Theorem 15 of S. Todorčević, *Remarks on cellularity
in products*, Compositio Math. 57 (1986).

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

open Set Filter Cardinal
open TopologyByExample.OpenProblems TopologyByExample.OpenProblems.PorterWoodsMonkSetTheory

namespace TopologyByExample.OpenProblems.Solutions.TbeOp1251

open TopologyByExample (OmegaOne)

/-! ### Counting lemmas -/

/-- For countably many properties, countably many witnesses suffice: some countable set contains
a witness of every property that has one. -/
theorem exists_countable_witnesses {α κ : Type*} [Countable κ] (Q : κ → α → Prop) :
    ∃ S : Set α, S.Countable ∧ ∀ k, (∃ a, Q k a) → ∃ a ∈ S, Q k a := by
  refine ⟨range fun k : {k // ∃ a, Q k a} ↦ Classical.choose k.property, countable_range _, ?_⟩
  intro k hk
  exact ⟨_, mem_range_self ⟨k, hk⟩, Classical.choose_spec hk⟩

/-- An uncountable set mapped into a countable type has an uncountable fibre. -/
theorem exists_not_countable_fiber {α κ : Type*} [Countable κ] {s : Set α}
    (hs : ¬s.Countable) (g : α → κ) : ∃ k, ¬{a ∈ s | g a = k}.Countable := by
  by_contra! h
  refine hs ((countable_iUnion h).mono fun a ha ↦ mem_iUnion.2 ⟨g a, ?_⟩)
  exact ⟨ha, rfl⟩

/-- An uncountable set is nonempty. -/
theorem nonempty_of_not_countable {α : Type*} {s : Set α} (hs : ¬s.Countable) : s.Nonempty :=
  ne_empty_iff_nonempty.1 fun he ↦ hs (he ▸ countable_empty)

/-- Every countable subset of `ω₁` has a strict upper bound. -/
theorem exists_gt_of_countable {s : Set OmegaOne} (hs : s.Countable) :
    ∃ θ : OmegaOne, ∀ x ∈ s, x < θ := by
  obtain ⟨u, hu⟩ := OmegaOne.bddAbove_of_countable hs
  obtain ⟨θ, hθ⟩ := exists_gt u
  exact ⟨θ, fun x hx ↦ (hu hx).trans_lt hθ⟩

/-- An uncountable subset of `ω₁` is uncountable above every point. -/
theorem not_countable_inter_Ioi {s : Set OmegaOne} (hs : ¬s.Countable) (θ : OmegaOne) :
    ¬{x ∈ s | θ < x}.Countable := by
  intro h
  refine hs ((h.union (OmegaOne.countable_Iic θ)).mono fun x hx ↦ ?_)
  rcases lt_or_ge θ x with hθ | hθ
  · exact Or.inl ⟨hx, hθ⟩
  · exact Or.inr hθ

/-! ### Scales -/

/-- An `ω₁`-scale: monotone functions, strictly increasing in the eventual order along `ω₁`,
with no common eventual upper bound. -/
structure IsScale (f : OmegaOne → ℕ → ℕ) : Prop where
  /-- Every member is monotone. -/
  monotone : ∀ a, Monotone (f a)
  /-- Later members are eventually strictly larger. -/
  eventually_lt : ∀ ⦃a b⦄, a < b → ∀ᶠ n in atTop, f a n < f b n
  /-- No function eventually dominates every member. -/
  unbounded : ∀ g : ℕ → ℕ, ∃ a, ¬∀ᶠ n in atTop, f a n ≤ g n

/-- Every countable family of functions, together with one more function `g`, is strictly
eventually dominated by a monotone function lying above `g`. -/
theorem exists_dominating (g : ℕ → ℕ) {ι : Type*} [Countable ι] (h : ι → ℕ → ℕ) :
    ∃ F : ℕ → ℕ, Monotone F ∧ (∀ n, g n ≤ F n) ∧ ∀ i, ∀ᶠ n in atTop, h i n < F n := by
  obtain ⟨e, he⟩ := exists_surjective_nat (Option ι)
  let M : ℕ → ℕ := fun n ↦ (Finset.range (n + 1)).sup fun j ↦ (e j).elim 0 fun i ↦ h i n
  let H : ℕ → ℕ := fun n ↦ g n + M n + 1
  have hH : ∀ n, H n ≤ ∑ m ∈ Finset.range (n + 1), H m := fun n ↦
    Finset.single_le_sum (fun _ _ ↦ Nat.zero_le _) (Finset.mem_range.2 (Nat.lt_succ_self n))
  refine ⟨fun n ↦ ∑ m ∈ Finset.range (n + 1), H m, ?_, ?_, ?_⟩
  · intro a b hab
    exact Finset.sum_le_sum_of_subset (Finset.range_subset_range.2 (by omega))
  · intro n
    exact (show g n ≤ H n by simp only [H]; omega).trans (hH n)
  · intro i
    obtain ⟨j, hj⟩ := he (some i)
    filter_upwards [eventually_ge_atTop j] with n hn
    have h1 : h i n ≤ M n := by
      have := Finset.le_sup (f := fun j ↦ (e j).elim 0 fun i ↦ h i n)
        (Finset.mem_range.2 (Nat.lt_succ_of_le hn))
      simpa [hj] using this
    exact (show h i n < H n by simp only [H]; omega).trans_le (hH n)

/-- One step of the recursion building a scale from an enumeration `e`. -/
def scaleStep (e : OmegaOne → ℕ → ℕ) (a : OmegaOne) (ih : ∀ b, b < a → ℕ → ℕ) : ℕ → ℕ :=
  Classical.choose <| @exists_dominating (e a) (Iio a) (OmegaOne.countable_Iio a).to_subtype
    fun b ↦ ih b.val b.property

/-- The recursion step is monotone, lies above `e a`, and eventually strictly dominates the
earlier values. -/
theorem scaleStep_spec (e : OmegaOne → ℕ → ℕ) (a : OmegaOne) (ih : ∀ b, b < a → ℕ → ℕ) :
    Monotone (scaleStep e a ih) ∧ (∀ n, e a n ≤ scaleStep e a ih n) ∧
      ∀ b (hb : b < a), ∀ᶠ n in atTop, ih b hb n < scaleStep e a ih n := by
  have := Classical.choose_spec <|
    @exists_dominating (e a) (Iio a) (OmegaOne.countable_Iio a).to_subtype
      fun b ↦ ih b.val b.property
  exact ⟨this.1, this.2.1, fun b hb ↦ this.2.2 ⟨b, hb⟩⟩

/-- The scale built from an enumeration `e` by recursion along `ω₁`. -/
def scaleOf (e : OmegaOne → ℕ → ℕ) : OmegaOne → ℕ → ℕ :=
  wellFounded_lt.fix (scaleStep e)

/-- The unfolding equation of `scaleOf`. -/
theorem scaleOf_eq (e : OmegaOne → ℕ → ℕ) (a : OmegaOne) :
    scaleOf e a = scaleStep e a fun b _ ↦ scaleOf e b :=
  wellFounded_lt.fix_eq _ _

/-- The recursion produces a scale as soon as the enumeration has no common eventual bound. -/
theorem isScale_scaleOf (e : OmegaOne → ℕ → ℕ)
    (he : ∀ g : ℕ → ℕ, ∃ a, ¬∀ᶠ n in atTop, e a n ≤ g n) : IsScale (scaleOf e) where
  monotone a := by
    rw [scaleOf_eq]
    exact (scaleStep_spec _ _ _).1
  eventually_lt a b hab := by
    rw [scaleOf_eq e b]
    exact (scaleStep_spec e b fun c _ ↦ scaleOf e c).2.2 a hab
  unbounded g := by
    obtain ⟨a, ha⟩ := he g
    refine ⟨a, fun h ↦ ha ?_⟩
    have hle : ∀ n, e a n ≤ scaleOf e a n := by
      rw [scaleOf_eq]
      exact (scaleStep_spec _ _ _).2.1
    filter_upwards [h] with n hn using (hle n).trans hn

variable {f : OmegaOne → ℕ → ℕ}

/-- An uncountable part of a scale is not pointwise bounded. -/
theorem IsScale.exists_gt (hf : IsScale f) {D : Set OmegaOne} (hD : ¬D.Countable)
    (g : ℕ → ℕ) : ∃ d ∈ D, ∃ n, g n < f d n := by
  by_contra! h
  obtain ⟨a, ha⟩ := hf.unbounded g
  obtain ⟨d, hdD, had⟩ := nonempty_of_not_countable (not_countable_inter_Ioi hD a)
  apply ha
  filter_upwards [hf.eventually_lt had] with n hn
  exact hn.le.trans (h d hdD n)

/-- The initial pattern `f x 0, …, f x (m - 1)` of length `m`. -/
def pat (f : OmegaOne → ℕ → ℕ) (m : ℕ) (x : OmegaOne) : List ℕ :=
  List.ofFn fun i : Fin m ↦ f x i

/-- A pattern of length `m` has length `m`. -/
@[simp]
theorem length_pat (m : ℕ) (x : OmegaOne) : (pat f m x).length = m :=
  List.length_ofFn

/-- Equal patterns of length `m` mean equal values below `m`. -/
theorem pat_eq {m : ℕ} {x y : OmegaOne} (h : pat f m x = pat f m y) :
    ∀ i < m, f x i = f y i := fun i hi ↦ congrFun (List.ofFn_inj.1 h) ⟨i, hi⟩

/-- **Todorčević's Lemma 16**, for `ω₁`: every uncountable part of a scale contains `α < β` with
`f α ≤ f β` everywhere. -/
theorem IsScale.exists_le (hf : IsScale f) {B : Set OmegaOne} (hB : ¬B.Countable) :
    ∃ a ∈ B, ∃ d ∈ B, a < d ∧ f a ≤ f d := by
  classical
  obtain ⟨S, hS, hSpat⟩ := exists_countable_witnesses
    fun (t : List ℕ) (b : OmegaOne) ↦ b ∈ B ∧ pat f t.length b = t
  obtain ⟨γ, hγ⟩ := exists_gt_of_countable hS
  have hcover : {x ∈ B | γ < x} ⊆
      ⋃ n₀ : ℕ, {d ∈ B | γ < d ∧ ∀ n ≥ n₀, f γ n ≤ f d n} := by
    rintro d ⟨hdB, hγd⟩
    obtain ⟨n₀, hn₀⟩ := eventually_atTop.1 (hf.eventually_lt hγd)
    exact mem_iUnion.2 ⟨n₀, hdB, hγd, fun n hn ↦ (hn₀ n hn).le⟩
  obtain ⟨n₀, hn₀⟩ : ∃ n₀ : ℕ, ¬{d ∈ B | γ < d ∧ ∀ n ≥ n₀, f γ n ≤ f d n}.Countable := by
    by_contra! h
    exact not_countable_inter_Ioi hB γ ((countable_iUnion h).mono hcover)
  set D := {d ∈ B | γ < d ∧ ∀ n ≥ n₀, f γ n ≤ f d n} with hD
  -- some coordinate takes infinitely many values on `D`
  have hex : ∃ n, ((fun d ↦ f d n) '' D).Infinite := by
    by_contra! h
    obtain ⟨d, hd, n, hn⟩ := hf.exists_gt hn₀ fun n ↦ (h n).toFinset.sup id
    exact hn.not_ge (Finset.le_sup (f := id) ((h n).mem_toFinset.2 ⟨d, hd, rfl⟩))
  set n₁ := Nat.find hex
  have hn₁ : ((fun d ↦ f d n₁) '' D).Infinite := Nat.find_spec hex
  have hlt : ∀ m < n₁, ((fun d ↦ f d m) '' D).Finite := fun m hm ↦
    Set.not_infinite.1 (Nat.find_min hex hm)
  -- finitely many patterns of length `n₁` occur on `D`
  have hpatfin : (pat f n₁ '' D).Finite := by
    have hpi : (Set.pi univ fun i : Fin n₁ ↦ (fun d ↦ f d i) '' D).Finite :=
      Set.Finite.pi fun i ↦ hlt i i.isLt
    refine (hpi.image List.ofFn).subset ?_
    rintro _ ⟨d, hd, rfl⟩
    exact ⟨fun i ↦ f d i, fun i _ ↦ ⟨d, hd, rfl⟩, rfl⟩
  obtain ⟨t₁, ht₁, ht₁inf⟩ : ∃ t ∈ pat f n₁ '' D,
      ((fun d ↦ f d n₁) '' {d ∈ D | pat f n₁ d = t}).Infinite := by
    by_contra! h
    apply hn₁
    refine (hpatfin.biUnion fun t ht ↦ h t ht).subset ?_
    rintro _ ⟨d, hd, rfl⟩
    exact mem_biUnion ⟨d, hd, rfl⟩ ⟨d, ⟨hd, rfl⟩, rfl⟩
  obtain ⟨d₀, hd₀, rfl⟩ := ht₁
  obtain ⟨a, haS, haB, hapat⟩ := hSpat (pat f n₁ d₀) ⟨d₀, hd₀.1, by rw [length_pat]⟩
  rw [length_pat] at hapat
  have haγ := hγ a haS
  obtain ⟨N, hN⟩ := eventually_atTop.1 (hf.eventually_lt haγ)
  obtain ⟨_, ⟨d, ⟨hdD, hdpat⟩, rfl⟩, hbig⟩ := ht₁inf.exists_gt (f a (max N (max n₀ n₁)))
  refine ⟨a, haB, d, hdD.1, haγ.trans hdD.2.1, fun n ↦ ?_⟩
  have hpat : ∀ i < n₁, f a i = f d i := pat_eq (hapat.trans hdpat.symm)
  rcases lt_or_ge n n₁ with h1 | h1
  · exact (hpat n h1).le
  rcases lt_or_ge n (max N (max n₀ n₁)) with h2 | h2
  · calc f a n ≤ f a (max N (max n₀ n₁)) := hf.monotone a h2.le
      _ ≤ f d n₁ := hbig.le
      _ ≤ f d n := hf.monotone d h1
  · calc f a n ≤ f γ n := (hN n ((le_max_left _ _).trans h2)).le
      _ ≤ f d n := hdD.2.2 n (((le_max_left _ _).trans (le_max_right _ _)).trans h2)

/-! ### The poset -/

/-- A finite set of indices is *free* when its functions are pairwise incomparable pointwise. -/
def IsFree (f : OmegaOne → ℕ → ℕ) (s : Finset OmegaOne) : Prop :=
  ∀ x ∈ s, ∀ y ∈ s, x ≠ y → ¬f x ≤ f y

/-- The poset of free finite sets, ordered by inclusion (larger sets are stronger). -/
abbrev FreePoset (f : OmegaOne → ℕ → ℕ) : Type := {s : Finset OmegaOne // IsFree f s}

/-- The poset of free finite sets of a scale does not have Knaster's property `K₂`. -/
theorem not_hasPropertyK (hf : IsScale f) : ¬HasPropertyK (FreePoset f) := by
  intro hK
  let sing : OmegaOne → FreePoset f := fun a ↦ ⟨{a}, by
    intro x hx y hy hxy
    rw [Finset.mem_singleton] at hx hy
    exact absurd (hx.trans hy.symm) hxy⟩
  have hinj : Function.Injective sing := fun a b h ↦ by
    simpa [sing] using congrArg Subtype.val h
  obtain ⟨B, hBA, hB, hBc⟩ := hK (range sing) fun h ↦
    not_countable_univ (by simpa using h.preimage hinj)
  have hB' : ¬(sing ⁻¹' B).Countable := fun h ↦ hB <| (h.image sing).mono fun p hp ↦ by
    obtain ⟨a, rfl⟩ := hBA hp
    exact ⟨a, hp, rfl⟩
  obtain ⟨a, ha, d, hd, had, hle⟩ := hf.exists_le hB'
  obtain ⟨r, har, hdr⟩ := hBc _ ha _ hd
  exact r.property a ((show ({a} : Finset OmegaOne) ⊆ r.val from har) (Finset.mem_singleton_self a))
    d ((show ({d} : Finset OmegaOne) ⊆ r.val from hdr) (Finset.mem_singleton_self d)) had.ne hle

/-- **Todorčević's Lemma 13**, specialised: the poset of free finite sets of a scale is ccc. -/
theorem ccc (hf : IsScale f) : SetTheory.CCC (FreePoset f) := by
  classical
  intro A hA
  by_contra hAc
  -- a Δ-system
  have hval_inj : Function.Injective fun p : FreePoset f ↦ (p.val : Set OmegaOne) :=
    fun p q h ↦ Subtype.ext (Finset.coe_injective h)
  have hE : ¬((fun p : FreePoset f ↦ (p.val : Set OmegaOne)) '' A).Countable := fun h ↦
    hAc ((h.preimage hval_inj).mono fun p hp ↦ mem_preimage.2 (mem_image_of_mem _ hp))
  obtain ⟨C, hCE, hC, Δ, hΔ, hpair⟩ := SetTheory.exists_uncountable_delta_system _
    (by rintro _ ⟨p, -, rfl⟩; exact p.val.finite_toSet) hE
  set A₁ := {p ∈ A | (p.val : Set OmegaOne) ∈ C}
  have hA₁ : ¬A₁.Countable := fun h ↦ hC <| (h.image _).mono fun c hc ↦ by
    obtain ⟨p, hp, rfl⟩ := hCE hc
    exact ⟨p, ⟨hp, hc⟩, rfl⟩
  set R := hΔ.toFinset
  have hR : ∀ p ∈ A₁, ∀ q ∈ A₁, p ≠ q → p.val ∩ q.val = R := by
    intro p hp q hq hpq
    have := hpair _ hp.2 _ hq.2 fun h ↦ hpq (hval_inj h)
    rw [← Finset.coe_inj, Finset.coe_inter, this, Set.Finite.coe_toFinset]
  -- a bound for the incomparability witnesses inside each condition
  have hKex : ∀ p : FreePoset f, ∃ K, ∀ x ∈ p.val, ∀ y ∈ p.val, x ≠ y → ∃ k < K, f y k < f x k := by
    intro p
    have h : ∀ z ∈ p.val ×ˢ p.val, ∀ᶠ K in atTop, z.1 ≠ z.2 → ∃ k < K, f z.2 k < f z.1 k := by
      rintro ⟨x, y⟩ hz
      by_cases hxy : x = y
      · exact Eventually.of_forall fun _ h ↦ (h hxy).elim
      · have hnle := p.property x (Finset.mem_product.1 hz).1 y (Finset.mem_product.1 hz).2 hxy
        obtain ⟨k, hk⟩ : ∃ k, f y k < f x k := by
          by_contra! h
          exact hnle fun k ↦ h k
        filter_upwards [eventually_gt_atTop k] with K hK _ using ⟨k, hK, hk⟩
    obtain ⟨K, hK⟩ := ((Filter.eventually_all_finset _).2 h).exists
    exact ⟨K, fun x hx y hy hxy ↦ hK (x, y) (Finset.mem_product.2 ⟨hx, hy⟩) hxy⟩
  choose K hK using hKex
  -- fix the witness bound and the set of initial patterns
  obtain ⟨⟨K₀, Pat⟩, hfib⟩ := exists_not_countable_fiber hA₁
    fun p ↦ (K p, (p.val \ R).image (pat f (K p)))
  set A₂ := {p ∈ A₁ | (K p, (p.val \ R).image (pat f (K p))) = (K₀, Pat)}
  have hA₂K : ∀ p ∈ A₂, K p = K₀ := fun p hp ↦ congrArg Prod.fst hp.2
  have hA₂P : ∀ p ∈ A₂, (p.val \ R).image (pat f K₀) = Pat := fun p hp ↦ by
    have := congrArg Prod.snd hp.2
    rw [hA₂K p hp] at this
    exact this
  have hW : ∀ p ∈ A₂, ∀ x ∈ p.val, ∀ y ∈ p.val, x ≠ y → ∃ k < K₀, f y k < f x k := by
    intro p hp
    rw [← hA₂K p hp]
    exact hK p
  have hrest : ∀ T : Set (FreePoset f), T.Countable → ∃ p ∈ A₂, p ∉ T := by
    intro T hT
    by_contra! h
    exact hfib (hT.mono h)
  -- conditions with a new element below a given bound are countably many
  have hlow : ∀ θ' : OmegaOne, {p ∈ A₂ | ∃ y ∈ p.val \ R, y ≤ θ'}.Countable := by
    intro θ'
    refine ((OmegaOne.countable_Iic θ').biUnion fun y _ ↦
      (?_ : {p ∈ A₂ | y ∈ p.val \ R}.Countable)).mono ?_
    · refine Set.Subsingleton.countable ?_
      rintro p ⟨hp, hyp⟩ q ⟨hq, hyq⟩
      by_contra hpq
      have hy : y ∈ p.val ∩ q.val :=
        Finset.mem_inter.2 ⟨(Finset.mem_sdiff.1 hyp).1, (Finset.mem_sdiff.1 hyq).1⟩
      rw [hR p hp.1 q hq.1 hpq] at hy
      exact (Finset.mem_sdiff.1 hyp).2 hy
    · rintro p ⟨hp, y, hy, hyθ⟩
      exact mem_biUnion (show y ∈ Iic θ' from hyθ)
        (show p ∈ {p ∈ A₂ | y ∈ p.val \ R} from ⟨hp, hy⟩)
  -- representatives for the countably many relevant data
  obtain ⟨S, hS, hSw⟩ := exists_countable_witnesses
    fun (kw : ℕ × Finset (List ℕ × ℕ)) (p : FreePoset f) ↦ p ∈ A₂ ∧
      ∀ x ∈ p.val \ R, ∀ c, (pat f K₀ x, c) ∈ kw.2 → c < f x kw.1
  obtain ⟨θ, hθ⟩ := exists_gt_of_countable
    (hS.biUnion fun p _ ↦ p.val.countable_toSet : (⋃ p ∈ S, (p.val : Set OmegaOne)).Countable)
  -- a condition `δ` whose new elements lie above `θ`
  obtain ⟨δ, hδA₂, hδT⟩ := hrest _ ((hlow θ).union hS)
  have hδS : δ ∉ S := fun h ↦ hδT (Or.inr h)
  have hδabove : ∀ y ∈ δ.val \ R, θ < y := fun y hy ↦
    not_le.1 fun h ↦ hδT (Or.inl ⟨hδA₂, y, hy, h⟩)
  -- a condition `α` whose new elements lie above all elements of `δ`
  obtain ⟨θ', hθ'⟩ := exists_gt_of_countable δ.val.countable_toSet
  obtain ⟨α, hαA₂, hαT⟩ := hrest _ (hlow θ')
  have hαabove : ∀ x ∈ α.val \ R, θ' < x := fun x hx ↦
    not_le.1 fun h ↦ hαT ⟨hαA₂, x, hx, h⟩
  have hk : ∀ z ∈ (α.val \ R) ×ˢ (δ.val \ R), ∀ᶠ n in atTop, f z.2 n < f z.1 n := by
    rintro ⟨x, y⟩ hz
    obtain ⟨hx, hy⟩ := Finset.mem_product.1 hz
    exact hf.eventually_lt ((hθ' y (Finset.mem_sdiff.1 hy).1).trans (hαabove x hx))
  obtain ⟨k, hk⟩ := ((Filter.eventually_all_finset _).2 hk).exists
  set w := (δ.val \ R).image fun y ↦ (pat f K₀ y, f y k)
  obtain ⟨β, hβS, hβA₂, hβw⟩ := hSw (k, w) ⟨α, hαA₂, fun x hx c hc ↦ by
    obtain ⟨y, hy, hyc⟩ := Finset.mem_image.1 hc
    rw [← (Prod.mk.inj hyc).2]
    exact hk (x, y) (Finset.mem_product.2 ⟨hx, hy⟩)⟩
  have hβδ : β ≠ δ := fun h ↦ hδS (h ▸ hβS)
  -- new elements of `β` and of `δ` are incomparable
  have hcross : ∀ x ∈ β.val \ R, ∀ y ∈ δ.val \ R, ¬f x ≤ f y ∧ ¬f y ≤ f x := by
    intro x hx y hy
    have hxy : x < y :=
      (hθ x (mem_biUnion hβS (Finset.mem_sdiff.1 hx).1)).trans (hδabove y hy)
    have hyx : ¬f y ≤ f x := fun hle ↦ by
      obtain ⟨n, hn⟩ := (hf.eventually_lt hxy).exists
      exact (hle n).not_gt hn
    have hyPat : pat f K₀ y ∈ Pat := hA₂P δ hδA₂ ▸ Finset.mem_image_of_mem _ hy
    rw [← hA₂P β hβA₂] at hyPat
    obtain ⟨y', hy', hy'pat⟩ := Finset.mem_image.1 hyPat
    by_cases hxy' : x = y'
    · subst hxy'
      refine ⟨fun hle ↦ ?_, hyx⟩
      have := hβw x hx (f y k) (Finset.mem_image.2 ⟨y, hy, by rw [hy'pat]⟩)
      exact (hle k).not_gt this
    · have hp := pat_eq hy'pat
      obtain ⟨k₁, hk₁, h₁⟩ :=
        hW β hβA₂ x (Finset.mem_sdiff.1 hx).1 y' (Finset.mem_sdiff.1 hy').1 hxy'
      obtain ⟨k₂, hk₂, h₂⟩ :=
        hW β hβA₂ y' (Finset.mem_sdiff.1 hy').1 x (Finset.mem_sdiff.1 hx).1 (Ne.symm hxy')
      refine ⟨fun hle ↦ ?_, fun hle ↦ ?_⟩
      · have := hle k₁
        rw [← hp k₁ hk₁] at this
        exact this.not_gt h₁
      · have := hle k₂
        rw [← hp k₂ hk₂] at this
        exact this.not_gt h₂
  -- so `β ∪ δ` is free, and `β`, `δ` are compatible
  have hβR : β.val ∩ δ.val = R := hR β hβA₂.1 δ hδA₂.1 hβδ
  have hfree : IsFree f (β.val ∪ δ.val) := by
    intro x hx y hy hxy
    rcases Finset.mem_union.1 hx with hxβ | hxδ <;> rcases Finset.mem_union.1 hy with hyβ | hyδ
    · exact β.property x hxβ y hyβ hxy
    · by_cases hxR : x ∈ R
      · rw [← hβR] at hxR
        exact δ.property x (Finset.mem_inter.1 hxR).2 y hyδ hxy
      by_cases hyR : y ∈ R
      · rw [← hβR] at hyR
        exact β.property x hxβ y (Finset.mem_inter.1 hyR).1 hxy
      exact (hcross x (Finset.mem_sdiff.2 ⟨hxβ, hxR⟩) y (Finset.mem_sdiff.2 ⟨hyδ, hyR⟩)).1
    · by_cases hyR : y ∈ R
      · rw [← hβR] at hyR
        exact δ.property x hxδ y (Finset.mem_inter.1 hyR).2 hxy
      by_cases hxR : x ∈ R
      · rw [← hβR] at hxR
        exact β.property x (Finset.mem_inter.1 hxR).1 y hyβ hxy
      exact (hcross y (Finset.mem_sdiff.2 ⟨hyβ, hyR⟩) x (Finset.mem_sdiff.2 ⟨hxδ, hxR⟩)).2
    · exact δ.property x hxδ y hyδ hxy
  exact hA β hβA₂.1.1 δ hδA₂.1.1 hβδ
    ⟨⟨_, hfree⟩, Finset.subset_union_left, Finset.subset_union_right⟩

/-! ### The theorem -/

open scoped Ordinal in
/-- **TBE-OP-1251.** If every ccc poset has Knaster's property `K₂`, then `ℵ₁ < 𝔟`. -/
theorem proved : PropertyKImpliesBoundingGtAlephOne := by
  intro hK
  by_contra hle
  rw [not_lt] at hle
  have hmem : boundingNumber ∈ {κ : Cardinal.{0} | ∃ F : Set (ℕ → ℕ), #F = κ ∧
      ∀ g : ℕ → ℕ, ∃ f ∈ F, ¬EventuallyLeNat f g} :=
    csInf_mem ⟨_, univ, rfl, fun g ↦ ⟨fun n ↦ g n + 1, mem_univ _, fun ⟨N, hN⟩ ↦ by
      have := hN N le_rfl
      dsimp only at this
      omega⟩⟩
  obtain ⟨F, hFcard, hF⟩ := hmem
  have hmk : #OmegaOne = aleph 1 := by
    change #(ω₁ : Ordinal.{0}).ToType = _
    rw [mk_toType, Ordinal.card_omega]
  obtain ⟨emb⟩ : Nonempty (F ↪ OmegaOne) := by
    rw [← Cardinal.le_def, hmk, hFcard]
    exact hle
  obtain ⟨f₀, hf₀, -⟩ := hF fun _ ↦ 0
  have : Nonempty F := ⟨⟨f₀, hf₀⟩⟩
  have hsurj := Function.invFun_surjective emb.injective
  set e : OmegaOne → ℕ → ℕ := fun a ↦ (Function.invFun emb a).val
  have he : ∀ g : ℕ → ℕ, ∃ a, ¬∀ᶠ n in atTop, e a n ≤ g n := by
    intro g
    obtain ⟨f₁, hf₁F, hf₁⟩ := hF g
    obtain ⟨a, ha⟩ := hsurj ⟨f₁, hf₁F⟩
    refine ⟨a, fun h ↦ hf₁ ?_⟩
    obtain ⟨N, hN⟩ := eventually_atTop.1 h
    refine ⟨N, fun n hn ↦ ?_⟩
    have := hN n hn
    simp only [e, ha] at this
    exact this
  have hf := isScale_scaleOf e he
  exact not_hasPropertyK hf (hK _ (ccc hf))

end TopologyByExample.OpenProblems.Solutions.TbeOp1251
