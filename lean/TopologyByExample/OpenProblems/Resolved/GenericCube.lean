/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import Mathlib.Data.Finsupp.Basic
public import Mathlib.SetTheory.Cardinal.Continuum
public import TopologyByExample.OpenProblems.Resolved.FinallyDense
import Mathlib.Topology.Baire.LocallyCompactRegular
import Mathlib.SetTheory.Cardinal.Arithmetic

/-!
# A generic family of functions under the Continuum Hypothesis

Let `J` be a finite set. Under the Continuum Hypothesis we construct functions `x ξ j` on `ω₁`, for
`ξ < ω₁` and `j ∈ J`, with the following properties. The values at `ν ≤ ξ` are prescribed. For
`ξ < ν` the function `j ↦ x ξ j ν` belongs to a given set `Λ`. For every admissible sequence of
finite tuples of finite sums of the functions there is a countable ordinal `β` such that every
condition on finitely many coordinates `≥ β` holds for infinitely many members of the sequence.

The values at the coordinate `ν` are chosen by recursion. By the Baire category theorem they can
satisfy countably many conditions, each of which says that infinitely many members of a given
infinite set of tuples of finite sums take given values at `ν`.

If every nontrivial sum of coordinates takes both values on `Λ`, all sequences of different finite
sums are admissible, and the set of all finite sums is hereditarily finally dense in the sense of
Hajnal and Juhász.

This file was written by Claude Opus 5.6 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

noncomputable section

open Set Filter Topology TopologicalSpace Cardinal

namespace TopologyByExample.OpenProblems.Resolved.GenericCube

open FinallyDense

variable {J : Type} [Fintype J]

/-- Finite formal sums of generators. -/
public abbrev Word (J : Type) : Type := OmegaOne →₀ (J → ZMod 2)

/-- The value of a formal sum when the generators have the values `h`. -/
@[expose] public def value (h : OmegaOne → J → ZMod 2) (c : Word J) : ZMod 2 :=
  c.sum fun i v ↦ ∑ j, v j * h i j

public theorem value_congr {h k : OmegaOne → J → ZMod 2} {c : Word J}
    (hk : ∀ i ∈ c.support, h i = k i) : value h c = value k c :=
  Finset.sum_congr rfl fun i hi ↦ by simp only [hk i hi]

public theorem value_add (h : OmegaOne → J → ZMod 2) (c d : Word J) :
    value h (c + d) = value h c + value h d :=
  Finsupp.sum_add_index' (fun _ ↦ by simp) fun ξ u v ↦ by
    simp [add_mul, Finset.sum_add_distrib]

theorem continuous_value (Λ : Set (J → ZMod 2)) (c : Word J) :
    Continuous fun h : OmegaOne → Λ ↦ value (fun i ↦ (h i : J → ZMod 2)) c := by
  refine continuous_finsetSum _ fun i _ ↦ continuous_finsetSum _ fun j _ ↦ ?_
  exact (continuous_of_discreteTopology (f := fun u : ZMod 2 ↦ c i j * u)).comp
    ((continuous_apply j).comp (continuous_subtypeVal.comp (continuous_apply i)))

/-- For countably many infinite sets of admissible tuples one can choose values of the generators in
`Λ` such that each of these sets contains infinitely many tuples with any given values. -/
@[expose] public def Splits (Λ : Set (J → ZMod 2)) (P : ℕ → (ℕ → ℕ → Word J) → Prop) : Prop :=
  ∀ (ι : Type) [Countable ι] (n : ι → ℕ) (w : ι → ℕ → ℕ → Word J) (T : ι → Set ℕ),
    (∀ i, P (n i) (w i)) → (∀ i, (T i).Infinite) →
      ∃ h : OmegaOne → J → ZMod 2, (∀ ξ, h ξ ∈ Λ) ∧
        ∀ i (e : ℕ → ZMod 2), {k ∈ T i | ∀ j < n i, value h (w i k j) = e j}.Infinite

/-- A finite condition for `Splits`. -/
public theorem splits_of {Λ : Set (J → ZMod 2)} {P : ℕ → (ℕ → ℕ → Word J) → Prop}
    (hΛ : Λ.Nonempty) (hloc : ∀ n w, P n w → ∀ T : Set ℕ, T.Infinite → ∀ (a : Finset OmegaOne)
      (h : OmegaOne → J → ZMod 2), (∀ ξ, h ξ ∈ Λ) → ∀ e : ℕ → ZMod 2, ∃ k ∈ T,
        ∃ h' : OmegaOne → J → ZMod 2, (∀ ξ, h' ξ ∈ Λ) ∧ (∀ ξ ∈ a, h' ξ = h ξ) ∧
          ∀ j < n, value h' (w k j) = e j) : Splits Λ P := by
  classical
  intro ι _ n w T hP hT
  have : Nonempty Λ := hΛ.to_subtype
  let c (t : Finset ℕ) (j : ℕ) : ZMod 2 := if j ∈ t then 1 else 0
  let O (p : ι × Finset ℕ × ℕ) : Set (OmegaOne → Λ) :=
    ⋃ k ∈ {k ∈ T p.1 | p.2.2 ≤ k},
      {h | ∀ j ∈ Finset.range (n p.1),
        value (fun i ↦ (h i : J → ZMod 2)) (w p.1 k j) = c p.2.1 j}
  have hO (p) : IsOpen (O p) := by
    refine isOpen_biUnion fun k _ ↦ ?_
    simp only [ofPred_forall]
    exact isOpen_biInter_finset fun j _ ↦
      (isOpen_discrete {c p.2.1 j}).preimage (continuous_value Λ _)
  have hd (p) : Dense (O p) := by
    obtain ⟨i, t, m⟩ := p
    refine dense_iff_inter_open.mpr fun U hU ⟨h, hh⟩ ↦ ?_
    obtain ⟨a, u, hu, hs⟩ := isOpen_pi_iff.mp hU h hh
    have hT' : {k ∈ T i | m ≤ k}.Infinite := by
      refine ((hT i).sdiff (finite_lt_nat m)).mono fun k hk ↦ ?_
      exact ⟨hk.1, not_lt.1 hk.2⟩
    obtain ⟨k, hk, h', hΛ', ha, he⟩ := hloc _ _ (hP i) _ hT' a (fun ξ ↦ h ξ)
      (fun ξ ↦ (h ξ).property) (c t)
    refine ⟨fun ξ ↦ ⟨h' ξ, hΛ' ξ⟩, hs fun ξ hξ ↦ ?_, mem_iUnion₂.mpr ⟨k, hk, fun j hj ↦
      he j (Finset.mem_range.1 hj)⟩⟩
    rw [show (⟨h' ξ, hΛ' ξ⟩ : Λ) = h ξ from Subtype.ext (ha ξ hξ)]
    exact (hu ξ hξ).2
  obtain ⟨h, hh⟩ := (dense_iInter_of_isOpen hO hd).nonempty
  refine ⟨fun i ↦ h i, fun i ↦ (h i).property, fun i e hfin ↦ ?_⟩
  obtain ⟨m, hm⟩ := hfin.bddAbove
  obtain ⟨k, ⟨hkT, hk⟩, hke⟩ :=
    mem_iUnion₂.mp (mem_iInter.mp hh (i, (Finset.range (n i)).filter (e · = 1), m + 1))
  refine absurd (hm ⟨hkT, fun j hj ↦ (hke j (Finset.mem_range.2 hj)).trans ?_⟩) (not_le.mpr hk)
  have h2 : ∀ u : ZMod 2, u ≠ 1 → 0 = u := by decide
  by_cases h : e j = 1
  · simp [c, hj, h]
  · simpa [c, hj, h] using h2 _ h

/-- Recursion along a well-founded relation for conditions that only depend on earlier values. -/
theorem exists_rec {α β : Type*} [Preorder α] [WellFoundedLT α] [Nonempty β]
    (R : α → (α → β) → β → Prop)
    (hR : ∀ a f g y, (∀ b < a, f b = g b) → R a f y → R a g y)
    (h : ∀ a f, ∃ y, R a f y) : ∃ f : α → β, ∀ a, R a f (f a) := by
  classical
  choose s hs using h
  let ext (a : α) (ih : ∀ b < a, β) (b : α) : β :=
    if h : b < a then ih b h else Classical.arbitrary β
  let f : α → β := wellFounded_lt.fix fun a ih ↦ s a (ext a ih)
  have hf (a : α) : f a = s a (ext a fun b _ ↦ f b) := wellFounded_lt.fix_eq _ a
  refine ⟨f, fun a ↦ ?_⟩
  rw [hf]
  refine hR a _ _ _ (fun b hb ↦ ?_) (hs a _)
  simp [ext, hb]

/-- The finite sum of generators described by a formal sum. -/
@[expose] public def total (x : OmegaOne → OmegaOne → J → ZMod 2) (c : Word J) : Cube :=
  fun ν ↦ value (fun ξ ↦ x ξ ν) c

omit [Fintype J] in
/-- Under the Continuum Hypothesis there are `ℵ₁` sequences of formal sums. -/
public theorem exists_enumeration [Finite J] (hCH : (𝔠 : Cardinal.{0}) = ℵ₁) :
    ∃ E : OmegaOne → ℕ → Word J, Function.Surjective E := by
  have hΩ : #OmegaOne = ℵ₁ := mk_omegaOne
  have h1 : #(Word J) ≤ ℵ₁ := by
    have hi : Infinite OmegaOne := by
      rw [Cardinal.infinite_iff, hΩ]
      exact aleph0_le_aleph 1
    have h3 : #(OmegaOne × (J → ZMod 2)) ≤ ℵ₁ := by
      rw [mk_prod, lift_id, lift_id, hΩ]
      exact mul_le_of_le (aleph0_le_aleph 1) le_rfl (mk_le_aleph0.trans (aleph0_le_aleph 1))
    refine (mk_le_of_injective (Finsupp.graph_injective OmegaOne (J → ZMod 2))).trans ?_
    rwa [mk_finset_of_infinite]
  have h2 : #(ℕ → Word J) ≤ #OmegaOne := by
    rw [mk_arrow, lift_id, lift_id, mk_nat, hΩ]
    refine (power_le_power_right h1).trans ?_
    rw [← hCH, continuum_power_aleph0]
  obtain ⟨f⟩ := h2
  exact ⟨Function.invFun f, Function.invFun_surjective f.injective⟩

theorem countable_nat : (Set.univ : Set ℕ).Countable := countable_univ

/-- There are countably many finite sets of pairs below a countable ordinal. -/
theorem countable_pairs (β : OmegaOne) :
    {t : Finset (OmegaOne × ℕ) | ∀ p ∈ t, p.1 < β}.Countable :=
  ((countable_ofPred_finite_subset
    ((OmegaOne.countable_Iio β).prod countable_nat)).preimage (f := fun t : Finset (OmegaOne × ℕ) ↦
      (t : Set (OmegaOne × ℕ))) Finset.coe_injective).mono fun t ht ↦
        show (t : Set (OmegaOne × ℕ)).Finite ∧ (t : Set (OmegaOne × ℕ)) ⊆ Iio β ×ˢ Set.univ from
          ⟨t.finite_toSet, fun p hp ↦ ⟨ht p hp, mem_univ _⟩⟩

/-- A challenge: a sequence of finite sums, the length of the tuples which it describes, a finite
set of coordinates, and the set of places where the prescribed value is `1`. -/
abbrev Challenge : Type := OmegaOne × ℕ × Finset OmegaOne × Finset (OmegaOne × ℕ)

/-- The generic family. Here `x ξ ν j` is the value of the generator `(ξ, j)` at `ν`. -/
public theorem exists_generic (hCH : (𝔠 : Cardinal.{0}) = ℵ₁) {Λ : Set (J → ZMod 2)}
    {P : ℕ → (ℕ → ℕ → Word J) → Prop} (hsplit : Splits Λ P)
    (p : OmegaOne → OmegaOne → J → ZMod 2) :
    ∃ x : OmegaOne → OmegaOne → J → ZMod 2, (∀ ξ ν, ν ≤ ξ → x ξ ν = p ξ ν) ∧
      (∀ ξ ν, ξ < ν → x ξ ν ∈ Λ) ∧ ∀ n w, P n w → ∃ β, ∀ b : Finset OmegaOne, (∀ ν ∈ b, β ≤ ν) →
        ∀ e : OmegaOne → ℕ → ZMod 2,
          {k | ∀ μ ∈ b, ∀ j < n, total x (w k j) μ = e μ j}.Infinite := by
  classical
  -- an enumeration of all sequences of formal sums, and of all double sequences
  obtain ⟨E, hE⟩ := exists_enumeration (J := J) hCH
  let D (η : OmegaOne) (k j : ℕ) : Word J := E η (Nat.pair k j)
  let c (t : Finset (OmegaOne × ℕ)) (μ : OmegaOne) (j : ℕ) : ZMod 2 := if (μ, j) ∈ t then 1 else 0
  let T (H : OmegaOne → OmegaOne → J → ZMod 2) (q : Challenge) : Set ℕ :=
    {k | ∀ μ ∈ q.2.2.1, ∀ j < q.2.1, value (H μ) (D q.1 k j) = c q.2.2.2 μ j}
  -- the challenges which are treated at a coordinate `ν`
  let Q (ν : OmegaOne) : Set Challenge :=
    {q | q.1 < ν ∧ (∀ i, ∀ ξ ∈ (E q.1 i).support, ξ < ν) ∧ (∀ μ ∈ q.2.2.1, μ < ν) ∧
      (∀ r ∈ q.2.2.2, r.1 < ν) ∧ P q.2.1 (D q.1)}
  have hQ (ν) : (Q ν).Countable :=
    ((OmegaOne.countable_Iio ν).prod (countable_nat.prod
      ((countable_below ν).prod (countable_pairs ν)))).mono
        fun q hq ↦ by
          obtain ⟨h1, -, h2, h3, -⟩ := hq
          exact ⟨h1, mem_univ _, h2, h3⟩
  let R (ν : OmegaOne) (H : OmegaOne → OmegaOne → J → ZMod 2) (h : OmegaOne → J → ZMod 2) : Prop :=
    (∀ ξ, ν ≤ ξ → h ξ = p ξ ν) ∧ (∀ ξ < ν, h ξ ∈ Λ) ∧
      ∀ q ∈ Q ν, (T H q).Infinite → ∀ e : ℕ → ZMod 2,
        {k ∈ T H q | ∀ j < q.2.1, value h (D q.1 k j) = e j}.Infinite
  obtain ⟨H, hH⟩ : ∃ H : OmegaOne → OmegaOne → J → ZMod 2, ∀ ν, R ν H (H ν) := by
    refine exists_rec R (fun ν H K h hHK hR ↦ ⟨hR.1, hR.2.1, fun q hq ↦ ?_⟩) fun ν H ↦ ?_
    · have : T K q = T H q := by
        ext k
        refine forall₂_congr fun μ hμ ↦ ?_
        rw [hHK μ (hq.2.2.1 μ hμ)]
      rw [this]
      exact hR.2.2 q hq
    · let ι := {q : Q ν // (T H q).Infinite}
      have : Countable (Q ν) := (hQ ν).to_subtype
      obtain ⟨h, hh, hs⟩ := hsplit ι (fun q ↦ q.val.val.2.1) (fun q ↦ D q.val.val.1)
        (fun q ↦ T H q.val) (fun q ↦ q.val.property.2.2.2.2) fun q ↦ q.property
      refine ⟨fun ξ ↦ if ξ < ν then h ξ else p ξ ν, fun ξ hξ ↦ ite_eq_right hξ.not_gt,
        fun ξ hξ ↦ by simpa only [ite_eq_left hξ] using hh ξ, fun q hq hi e ↦ ?_⟩
      refine (hs ⟨⟨q, hq⟩, hi⟩ e).mono fun k hk ↦ ?_
      refine ⟨hk.1, fun j hj ↦ ?_⟩
      rw [← hk.2 j hj]
      exact value_congr fun ξ hξ ↦ ite_eq_left (hq.2.1 _ ξ hξ)
  refine ⟨fun ξ ν ↦ H ν ξ, fun ξ ν h ↦ (hH ν).1 ξ h, fun ξ ν h ↦ (hH ν).2.1 ξ h, fun n w hw ↦ ?_⟩
  obtain ⟨η, hη⟩ := hE fun i ↦ w i.unpair.1 i.unpair.2
  have hD : D η = w := by
    funext k j
    simp only [D, hη, Nat.unpair_pair]
  clear_value D
  subst hD
  obtain ⟨β₀, hβ₀⟩ := OmegaOne.bddAbove_of_countable
    ((countable_iUnion fun i ↦ (E η i).support.countable_toSet).insert η)
  obtain ⟨β, hβ⟩ := exists_gt β₀
  refine ⟨β, fun b hb e ↦ ?_⟩
  change {k | ∀ μ ∈ b, ∀ j < n, value (H μ) (D η k j) = e μ j}.Infinite
  induction b using Finset.induction_on_max with
  | empty => simpa using infinite_univ (α := ℕ)
  | insert ν b hlt ih =>
    have hν : β ≤ ν := hb ν (Finset.mem_insert_self _ _)
    let t := (b ×ˢ Finset.range n).filter fun r ↦ e r.1 r.2 = 1
    have hct : ∀ μ ∈ b, ∀ j < n, c t μ j = e μ j := fun μ hμ j hj ↦ by
      have h2 : ∀ u : ZMod 2, u ≠ 1 → 0 = u := by decide
      by_cases h : e μ j = 1
      · simp [c, t, hμ, hj, h]
      · simpa [c, t, hμ, hj, h] using h2 _ h
    have hq : (η, n, b, t) ∈ Q ν := by
      refine ⟨(hβ₀ (mem_insert _ _)).trans_lt (hβ.trans_le hν), fun i ξ hξ ↦ ?_, hlt, fun r hr ↦ ?_,
        hw⟩
      · exact (hβ₀ (mem_insert_of_mem _ (mem_iUnion.mpr ⟨i, hξ⟩))).trans_lt (hβ.trans_le hν)
      · exact hlt _ (Finset.mem_product.1 (Finset.mem_of_mem_filter r hr)).1
    have hT : T H (η, n, b, t) = {k | ∀ μ ∈ b, ∀ j < n, value (H μ) (D η k j) = e μ j} := by
      ext k
      refine forall₂_congr fun μ hμ ↦ forall₂_congr fun j hj ↦ ?_
      change value (H μ) (D η k j) = c t μ j ↔ _
      rw [hct μ hμ j hj]
    have hi := ih fun μ hμ ↦ hb μ (Finset.mem_insert_of_mem hμ)
    rw [← hT] at hi
    refine ((hH ν).2.2 _ hq hi (e ν)).mono fun k hk μ hμ j hj ↦ ?_
    obtain ⟨hk1, hk2⟩ := hk
    rw [hT] at hk1
    rcases Finset.mem_insert.mp hμ with hμ | hμ
    · rw [hμ]
      exact hk2 j hj
    · exact hk1 μ hμ j hj

/-- If all sequences of different formal sums are admissible, the finite sums of the generic family
form a hereditarily finally dense set. -/
public theorem hfd_range {x : OmegaOne → OmegaOne → J → ZMod 2} (h : ∀ w : ℕ → ℕ → Word J,
    Function.Injective (fun k ↦ w k 0) → ∃ β, ∀ b : Finset OmegaOne, (∀ ν ∈ b, β ≤ ν) →
      ∀ e : OmegaOne → ℕ → ZMod 2,
        {k | ∀ μ ∈ b, ∀ j < 1, total x (w k j) μ = e μ j}.Infinite) : HFD (range (total x)) := by
  intro S hS hSi
  let f := hSi.natEmbedding
  choose w hw using fun n ↦ hS (f n).property
  have hinj : Function.Injective fun n ↦ total x (w n) := fun m n h ↦
    f.injective <| Subtype.ext <| (hw m).symm.trans (h.trans (hw n))
  obtain ⟨β, hβ⟩ := h (fun k _ ↦ w k) fun m n h ↦ hinj (congrArg (total x) h)
  refine ⟨β, fun b hb e ↦ ((hβ b hb fun μ _ ↦ e μ).image hinj.injOn).mono ?_⟩
  rintro _ ⟨n, hn, rfl⟩
  exact ⟨(congrArg (· ∈ S) (hw n)).mpr (f n).property, fun μ hμ ↦ hn μ hμ 0 one_pos⟩

/-- Every nontrivial sum of coordinates takes both values on `Λ`. -/
@[expose] public def Ample (Λ : Set (J → ZMod 2)) : Prop :=
  Λ.Nonempty ∧ ∀ c : J → ZMod 2, c ≠ 0 → ∀ i : ZMod 2, ∃ v ∈ Λ, ∑ j, c j * v j = i

omit [Fintype J] in
/-- There are finitely many formal sums whose generators belong to a finite set. -/
public theorem finite_support_subset [Finite J] (a : Finset OmegaOne) :
    {c : Word J | c.support ⊆ a}.Finite := by
  refine Finite.of_finite_image (f := fun c (i : a) ↦ c i) (toFinite _) fun c hc d hd h ↦ ?_
  ext1 i
  by_cases hi : i ∈ a
  · exact congrFun h ⟨i, hi⟩
  · rw [Finsupp.notMem_support_iff.mp fun h ↦ hi (hc h),
      Finsupp.notMem_support_iff.mp fun h ↦ hi (hd h)]

/-- For an ample set of values all sequences of different formal sums are admissible. -/
public theorem Ample.splits {Λ : Set (J → ZMod 2)} (hΛ : Ample Λ) :
    Splits Λ fun n w ↦ n = 1 ∧ Function.Injective fun k ↦ w k 0 := by
  classical
  refine splits_of hΛ.1 fun n w ⟨hn, hw⟩ T hT a h hh e ↦ ?_
  subst hn
  have hfin := finite_support_subset (J := J) a
  obtain ⟨m, hm, hma⟩ := (hT.sdiff (hfin.preimage hw.injOn)).nonempty
  obtain ⟨k, hk, hka⟩ := Finset.not_subset.mp hma
  obtain ⟨v, hv, hve⟩ := hΛ.2 (w m 0 k) (Finsupp.mem_support_iff.mp hk)
    (e 0 - ∑ i ∈ (w m 0).support.erase k, ∑ j, w m 0 i j * h i j)
  refine ⟨m, hm, Function.update h k v, fun ξ ↦ ?_, fun ξ hξ ↦ ?_, fun j hj ↦ ?_⟩
  · by_cases hξ : ξ = k
    · rw [hξ, Function.update_self]
      exact hv
    · rw [Function.update_of_ne hξ]
      exact hh ξ
  · exact Function.update_of_ne (ne_of_mem_of_not_mem hξ hka) _ _
  · obtain rfl : j = 0 := by omega
    change ∑ i ∈ (w m 0).support, ∑ j, w m 0 i j * Function.update h k v i j = e 0
    have h1 : ∑ i ∈ (w m 0).support.erase k, ∑ j, w m 0 i j * Function.update h k v i j =
        ∑ i ∈ (w m 0).support.erase k, ∑ j, w m 0 i j * h i j :=
      Finset.sum_congr rfl fun i hi ↦ by rw [Function.update_of_ne (Finset.ne_of_mem_erase hi)]
    have h2 := Finset.add_sum_erase (w m 0).support
      (fun i ↦ ∑ j, w m 0 i j * Function.update h k v i j) hk
    rw [← h2, h1]
    simp only [Function.update_self]
    rw [hve]
    exact sub_add_cancel _ _

/-- The sum of generators as a homomorphism. -/
@[expose] public def totalHom (x : OmegaOne → OmegaOne → J → ZMod 2) :
    Word J →+ Cube where
  toFun := total x
  map_zero' := rfl
  map_add' c d := funext fun _ ↦ value_add _ c d

/-- A generator is the sum of a word with one letter. -/
public theorem total_single [DecidableEq J] (x : OmegaOne → OmegaOne → J → ZMod 2)
    (ξ : OmegaOne) (j : J) (ν : OmegaOne) :
    total x (Finsupp.single ξ (Pi.single j 1)) ν = x ξ ν j := by
  change (Finsupp.single ξ (Pi.single j 1)).sum (fun i v ↦ ∑ k, v k * x i ν k) = _
  rw [Finsupp.sum_single_index (by simp)]
  simp [Pi.single_apply]

/-- Under the Continuum Hypothesis a family of `ℵ₁` functions has all countable restrictions, each
at arbitrarily large indices. -/
public theorem exists_book (hCH : (𝔠 : Cardinal.{0}) = ℵ₁) :
    ∃ y : OmegaOne → Cube, ∀ (β : OmegaOne) (u : Cube), ∃ ξ, β ≤ ξ ∧ ∀ ν < β, y ξ ν = u ν := by
  have hc : #(OmegaOne × OmegaOne × (ℕ → ZMod 2)) ≤ #OmegaOne := by
    have h2 : #(ℕ → ZMod 2) = 𝔠 := by simp
    rw [mk_prod, mk_prod, h2, hCH, mk_omegaOne]
    simp [mul_eq_self (aleph0_le_aleph 1)]
  obtain ⟨f⟩ := hc
  let e : OmegaOne → OmegaOne × OmegaOne × (ℕ → ZMod 2) := Function.invFun f
  have he : Function.Surjective e := Function.invFun_surjective f.injective
  have hi (β : OmegaOne) : ∃ i : Iio β → ℕ, Function.Injective i := by
    have := (OmegaOne.countable_Iio β).to_subtype
    exact exists_injective_nat _
  choose i hi using hi
  refine ⟨fun ξ ν ↦ if h : ν < (e ξ).2.1 then (e ξ).2.2 (i _ ⟨ν, h⟩) else 0, fun β u ↦ ?_⟩
  let r : ℕ → ZMod 2 := Function.extend (i β) (fun ν ↦ u ν) 0
  obtain ⟨ξ, hβ, hξ⟩ : ∃ ξ, β ≤ ξ ∧ (e ξ).2 = (β, r) := by
    by_contra! h
    have hsub : (univ : Set OmegaOne) ⊆ (fun ξ ↦ (e ξ).1) '' Iio β := fun α _ ↦ by
      obtain ⟨ξ, hξ⟩ := he (α, β, r)
      refine ⟨ξ, not_le.mp fun hle ↦ h ξ hle (by rw [hξ]), by simp [hξ]⟩
    have := ((OmegaOne.countable_Iio β).image _).mono hsub
    exact not_countable (countable_univ_iff.mp this)
  refine ⟨ξ, hβ, fun ν hν ↦ ?_⟩
  have key (q : OmegaOne × (ℕ → ZMod 2)) (hq : q = (β, r)) :
      (if h : ν < q.1 then q.2 (i _ ⟨ν, h⟩) else 0) = r (i β ⟨ν, hν⟩) := by
    subst hq
    exact dite_eq_left hν
  exact (key _ hξ).trans ((hi _).extend_apply _ _ _)

end TopologyByExample.OpenProblems.Resolved.GenericCube
