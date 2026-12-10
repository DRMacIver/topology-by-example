/-
Copyright (c) 2026 Lucas Wiman. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Lucas Wiman
-/
module

public import TopologyByExample.Axioms.Independence.CardinalCharacteristics
public import TopologyByExample.OpenProblems.ArhangelskiiTkachenkoGroups1
public import TopologyByExample.Theorems.EventualBounds
import TopologyByExample.Axioms.SetTheoryFoundation
import TopologyByExample.OpenProblems.Solutions.RealPowerWords
import TopologyByExample.Spaces.OmegaOne

/-!
# TBE-OP-4407: locally compact summands of the real Σ-product, and the dominating number

TBE-OP-4407 is the locally compact instance of Open Problem 4.6.8 of Arhangel'skii and
Tkachenko, *Topological Groups and Related Structures* (Sec. 4.6, p. 272): for an index set `I`
of cardinality `ℵ₁`, does the `Σ`-product `Σ` of `I` copies of `ℝ` (the functions `I → ℝ` with
countable support, with the product topology) contain locally compact subspaces `A` and `B`
with `A + B = Σ`? In the book's terms, does some locally compact subspace have a locally compact
grasp on `Σ` (the definition of grasp is on p. 265). The statement was compared with the printed
page. The printed 4.6.8 asks the reader to consider analogues of Problems 4.6.5–4.6.7 for the
`Σ`-product; the catalogue records this instance as a question open in ZFC.

As formalized, the statement is equivalent to `𝔡 = ℵ₁`, where `𝔡` is the dominating number
(`iff_dominatingNumber_eq`), so it has no answer in ZFC: it holds under CH and fails whenever
`𝔡 > ℵ₁`, for instance after adding `ℵ₂` Cohen reals.

* Necessity. Fix countably many distinct coordinates `iₙ`. The map `A × B → ℝ^ℕ`,
  `(a, b) ↦ (a(iₙ) + b(iₙ))ₙ`, is continuous and its image contains every sequence of natural
  numbers. The space `A × B` is locally compact of weight at most `ℵ₁`, so it is covered by at
  most `ℵ₁` compact sets; the coordinatewise bounds of their images form a dominating family of
  size at most `ℵ₁`.
* Sufficiency. A dominating family of size `ℵ₁` gives a cover of `Σ` by `ℵ₁` compact boxes, each
  supported on a countable initial segment of `I ≃ ω₁`. Two fresh marker coordinates per box
  split each point of a box as a sum of its restriction to one set of coordinates and its
  restriction to the complement, each shifted by a marker; the marker separates the images of
  different boxes, so each of `A` and `B` is a disjoint union of relatively open compact pieces.

Through the library's certificate for `𝔡 = ℵ₁`, the statement is expressed, in the ambient
universe `ZFSet.{0}`, by a sentence of set theory that holds in one countable transitive model of
ZFC and fails in another (`independentOfZFC`). What is certified is precisely this: the
cardinal-characteristic sentence for `𝔡 = ℵ₁`, which in `ZFSet.{0}` is equivalent to `𝔡 = ℵ₁`,
is independent of ZFC; and `iff_dominatingNumber_eq` is a theorem of Lean's type theory linking
the topological statement to `𝔡 = ℵ₁`. No first-order encoding of the topological statement
itself is given, and the equivalence is not a derivation in ZFC (see
`TopologyByExample.Forcing.Bridge.Basic`).

No published source recording this equivalence was found, and it is not claimed as new. The
equivalence and its Lean proof were written by an AI model (OpenAI's Codex, GPT-6.2 Astra), and
were checked by Claude agents and by Lean; they have not been checked by a human.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

public noncomputable section

open Set Function Cardinal Filter Topology TopologicalSpace
open TopologyByExample.Forcing
open TopologyByExample.CardinalCharacteristics
open TopologyByExample.OpenProblems.ArhangelskiiTkachenkoGroups1

namespace TopologyByExample.OpenProblems.Solutions.TbeOp4407

private abbrev S (I : Type) := SigmaProduct I ℝ 0

private theorem mk_ord : #OmegaOne = ℵ₁ := by
  change #((Ordinal.omega 1 : Ordinal.{0}).ToType) = ℵ₁
  rw [Cardinal.mk_toType, Ordinal.card_omega]

private theorem small {I : Type} (hI : #I = ℵ₁) (A : Set (S I)) :
    RealPowerWords.SmallBasis A := by
  obtain ⟨B, hB, hcard⟩ := RealPowerWords.smallBasis_subspace hI {f | {i | f i ≠ 0}.Countable}
  exact ⟨_, hB.induced (Subtype.val : A → S I), mk_image_le.trans hcard⟩

private theorem compact_bounds {X : Type} [TopologicalSpace X] [LocallyCompactSpace X]
    (hb : RealPowerWords.SmallBasis X) (f : ℕ → X → ℝ) (hc : ∀ n, Continuous (f n))
    (honto : ∀ u : ℕ → ℕ, ∃ x, ∀ n, f n x = (u n : ℝ)) :
    CardinalCharacteristics.dominatingNumber ≤ ℵ₁ := by
  classical
  obtain ⟨B, hB, hcard⟩ := hb
  let good := {U : B | ∃ K : Set X, IsCompact K ∧ U.val ⊆ K}
  choose K hk hsub using fun U : good ↦ U.property
  have bound (U : good) (n : ℕ) : ∃ m : ℕ, ∀ x ∈ K U, f n x ≤ m := by
    obtain ⟨r, hr⟩ := ((hk U).image (hc n)).bddAbove
    obtain ⟨m, hm⟩ := exists_nat_ge r
    exact ⟨m, fun x hx ↦ (hr (mem_image_of_mem _ hx)).trans hm⟩
  choose v hv using bound
  have hd : CardinalCharacteristics.IsDominating (range v) := by
    intro u
    obtain ⟨x, hx⟩ := honto u
    obtain ⟨C, hC, hxC⟩ := exists_compact_mem_nhds x
    obtain ⟨U, hU, hxU, huC⟩ := hB.mem_nhds_iff.mp hxC
    let t : good := ⟨⟨U, hU⟩, C, hC, huC⟩
    refine ⟨v t, mem_range_self _, Eventually.of_forall fun n ↦ ?_⟩
    have h := hv t n x (hsub t hxU)
    rw [hx n] at h
    exact_mod_cast h
  exact hd.dominatingNumber_le.trans (mk_range_le.trans ((mk_subtype_le _).trans hcard))

private theorem necessary (h : At468SigmaProductRealsOmegaOneLocallyCompactSelfGrasp) :
    CardinalCharacteristics.dominatingNumber = ℵ₁ := by
  classical
  obtain ⟨A, B, hA, hB, hsum⟩ := h OmegaOne mk_ord
  let e := Infinite.natEmbedding OmegaOne
  let f (n : ℕ) (x : A × B) := x.1.val.val (e n) + x.2.val.val (e n)
  have hc (n : ℕ) : Continuous (f n) := by
    have he : Continuous (fun x : S OmegaOne ↦ x.val (e n)) :=
      (continuous_apply _).comp continuous_subtypeVal
    exact ((he.comp continuous_subtypeVal).comp continuous_fst).add
      ((he.comp continuous_subtypeVal).comp continuous_snd)
  apply le_antisymm _ aleph_one_le_dominatingNumber
  apply compact_bounds ((small mk_ord A).prod (small mk_ord B)) f hc
  intro u
  let g := Function.extend e (fun n ↦ (u n : ℝ)) (fun _ ↦ 0)
  have hg : {i | g i ≠ 0}.Countable := by
    apply (countable_range e).mono
    intro i hi
    by_contra hn
    exact hi (Function.extend_apply' _ _ _ hn)
  obtain ⟨a, ha, b, hb, hab⟩ := hsum ⟨g, hg⟩
  refine ⟨(⟨a, ha⟩, ⟨b, hb⟩), fun n ↦ ?_⟩
  exact (congrFun hab (e n)).trans
    (e.injective.extend_apply (fun n ↦ (u n : ℝ)) (fun _ ↦ 0) n)

private theorem pointwise_family (hd : CardinalCharacteristics.dominatingNumber = ℵ₁) :
    ∃ (D : Type) (v : D → ℕ → ℕ), #D ≤ ℵ₁ ∧ ∀ u : ℕ → ℕ, ∃ d, ∀ n, u n ≤ v d n := by
  obtain ⟨F, hF, hcard⟩ := exists_dominating_cardinal_eq
  refine ⟨F × ℕ, fun d n ↦ max d.2 (d.1.val n), ?_, ?_⟩
  · simp only [mk_prod, lift_id, mk_nat, hcard, hd]
    exact (mul_eq_left aleph0_lt_aleph_one.le aleph0_lt_aleph_one.le aleph0_ne_zero).le
  · intro u
    obtain ⟨f, hf, h⟩ := hF u
    obtain ⟨N, hN⟩ := eventually_atTop.1 h
    refine ⟨(⟨f, hf⟩, (Finset.range N).sup u), fun n ↦ ?_⟩
    by_cases hn : n < N
    · exact (Finset.le_sup (f := u) (Finset.mem_range.mpr hn)).trans (le_max_left _ _)
    · exact (hN n (le_of_not_gt hn)).trans (le_max_right _ _)

private def box {I : Type} (r : I → ℕ) : Set (S I) :=
  Subtype.val ⁻¹' univ.pi (fun i ↦ Icc (-(r i : ℝ)) (r i : ℝ))

private theorem compact_box {I : Type} (r : I → ℕ) (hr : {i | r i ≠ 0}.Countable) :
    IsCompact (box r) := by
  unfold box
  have hi : IsInducing (Subtype.val : S I → I → ℝ) := ⟨rfl⟩
  apply hi.isCompact_preimage' (isCompact_univ_pi fun _ ↦ isCompact_Icc)
  intro f hf
  refine ⟨⟨f, hr.mono fun i hi ↦ ?_⟩, rfl⟩
  intro hz
  have h := hf i trivial
  apply hi
  simpa [hz] using h

private theorem compact_cover {I : Type} (hI : #I = ℵ₁)
    (hd : CardinalCharacteristics.dominatingNumber = ℵ₁) :
    ∃ (T : Type) (K : T → Set (S I)), #T ≤ ℵ₁ ∧
      (∀ t, IsCompact (K t)) ∧ ∀ g, ∃ t, g ∈ K t := by
  classical
  obtain ⟨D, v, hD, hv⟩ := pointwise_family hd
  let e : I ≃ OmegaOne := (Cardinal.eq.mp (hI.trans mk_ord.symm)).some
  let seg (a : OmegaOne) := e ⁻¹' Iic a
  have hs (a) : (seg a).Countable := (OmegaOne.countable_Iic a).preimage e.injective
  choose num hn using fun a ↦ Set.countable_iff_exists_injective.mp (hs a)
  let r (t : OmegaOne × D) (i : I) :=
    if h : i ∈ seg t.1 then v t.2 (num t.1 ⟨i, h⟩) else 0
  refine ⟨OmegaOne × D, fun t ↦ box (r t), ?_, ?_, ?_⟩
  · simp only [mk_prod, lift_id, mk_ord]
    exact (mul_le_mul' le_rfl hD).trans (mul_eq_self aleph0_lt_aleph_one.le).le
  · intro t
    apply compact_box
    exact (hs t.1).mono fun i hi ↦ by
      by_contra hn
      exact hi (by simp [r, hn])
  · intro g
    obtain ⟨a, ha⟩ := OmegaOne.bddAbove_of_countable (g.property.image e)
    let w (i : seg a) := ⌈|g.val i|⌉₊
    let u := Function.extend (num a) w (fun _ ↦ 0)
    obtain ⟨d, hd'⟩ := hv u
    refine ⟨(a, d), fun i _ ↦ abs_le.mp ?_⟩
    by_cases hi : i ∈ seg a
    · have h := hd' (num a ⟨i, hi⟩)
      change Function.extend (num a) w _ _ ≤ _ at h
      rw [(hn a).extend_apply] at h
      have h' : (w ⟨i, hi⟩ : ℝ) ≤ v d (num a ⟨i, hi⟩) := by exact_mod_cast h
      simpa [r, hi] using (Nat.le_ceil |g.val i|).trans h'
    · have hz : g.val i = 0 := by
        by_contra h
        exact hi (ha (mem_image_of_mem e h))
      simp [r, hi, hz]

private def side {I T : Type} (e : Bool × T ↪ I) (i : I) : Bool :=
  open Classical in decide (i ∈ range fun t ↦ e (true, t))

private theorem side_at {I T : Type} (e : Bool × T ↪ I) (b : Bool) (t : T) :
    side e (e (b, t)) = b := by
  cases b <;> simp [side, mem_range, e.injective.eq_iff]

private def partVal {I T : Type} (e : Bool × T ↪ I) (b : Bool) (t : T) (g : S I) (i : I) : ℝ :=
  open Classical in
  (if side e i = b then g.val i else 0) +
    (if i = e (true, t) ∨ i = e (false, t) then (if b then 1 else -1) else 0)

private def part {I T : Type} (e : Bool × T ↪ I) (b : Bool) (t : T) (g : S I) : S I := by
  classical
  refine ⟨partVal e b t g, ((g.property.insert (e (true, t))).insert (e (false, t))).mono ?_⟩
  intro i hi
  by_contra hn
  simp only [mem_insert_iff, mem_ofPred_eq, not_or, not_not] at hn
  exact hi (by simp [partVal, hn.1, hn.2.1, hn.2.2])

private theorem continuous_part {I T : Type} (e : Bool × T ↪ I) (b : Bool) (t : T) :
    Continuous (part e b t) := by
  classical
  apply Continuous.subtype_mk
  apply continuous_pi
  intro i
  have he : Continuous (fun g : S I ↦ g.val i) :=
    (continuous_apply _).comp continuous_subtypeVal
  by_cases h : side e i = b
  · simp only [partVal, h, ↓reduceIte]
    exact he.add_const _
  · simp only [partVal, h, ↓reduceIte]
    exact continuous_const

private theorem marker {I T : Type} (e : Bool × T ↪ I) (b : Bool) (t u : T) (g : S I) :
    (part e b u g).val (e (!b, t)) ≠ 0 ↔ t = u := by
  classical
  change partVal _ _ _ _ _ ≠ 0 ↔ _
  cases b <;> by_cases h : t = u <;> simp [partVal, side_at, h, e.injective.eq_iff]

private theorem compact_summand {X T : Type} [TopologicalSpace X] [T2Space X]
    (K : T → Set X) (hK : ∀ t, IsCompact (K t)) (U : T → Set X) (ho : ∀ t, IsOpen (U t))
    (hsep : ∀ t u, ∀ x ∈ K u, x ∈ U t ↔ t = u) :
    LocallyCompactSpace (⋃ t, K t : Set X) := by
  let A := ⋃ t, K t
  have : WeaklyLocallyCompactSpace A := by
    constructor
    intro x
    obtain ⟨t, ht⟩ := mem_iUnion.mp x.property
    let V := (Subtype.val : A → X) ⁻¹' K t
    have hV : IsCompact V := IsInducing.subtypeVal.isCompact_preimage' (hK t) (by
      simpa only [Subtype.range_coe] using (subset_iUnion K t))
    refine ⟨V, hV, mem_of_superset (((ho t).preimage continuous_subtypeVal).mem_nhds
      ((hsep t t x.val ht).mpr rfl)) ?_⟩
    intro y hy
    obtain ⟨u, hu⟩ := mem_iUnion.mp y.property
    change y.val ∈ K t
    rwa [(hsep t u y.val hu).mp hy]
  exact inferInstanceAs (LocallyCompactSpace A)

private theorem sufficient (hd : CardinalCharacteristics.dominatingNumber = ℵ₁) :
    At468SigmaProductRealsOmegaOneLocallyCompactSelfGrasp := by
  classical
  intro I hI
  obtain ⟨T, K, hcard, hK, hcover⟩ := compact_cover hI hd
  have htag : #(Bool × T) ≤ #I := by
    rw [hI, mk_prod, lift_id, lift_id, mk_bool]
    have h2 : (2 : Cardinal.{0}) ≤ ℵ₁ := (by simp : (2 : Cardinal.{0}) ≤ ℵ₀).trans
      aleph0_lt_aleph_one.le
    exact (mul_le_mul' h2 hcard).trans (mul_eq_self aleph0_lt_aleph_one.le).le
  let e : Bool × T ↪ I := ((Cardinal.le_def _ _).mp htag).some
  let C (b : Bool) (t : T) := part e b t '' K t
  let A (b : Bool) := ⋃ t, C b t
  have hlc (b) : LocallyCompactSpace (A b) := by
    apply compact_summand (C b) (fun t ↦ (hK t).image (continuous_part e b t))
      (fun t ↦ {x | x.val (e (!b, t)) ≠ 0})
    · intro t
      exact isOpen_ne_fun ((continuous_apply _).comp continuous_subtypeVal) continuous_const
    · rintro t u _ ⟨g, _, rfl⟩
      exact marker e b t u g
  refine ⟨A true, A false, hlc true, hlc false, fun g ↦ ?_⟩
  obtain ⟨t, ht⟩ := hcover g
  refine ⟨part e true t g, mem_iUnion.mpr ⟨t, mem_image_of_mem _ ht⟩,
    part e false t g, mem_iUnion.mpr ⟨t, mem_image_of_mem _ ht⟩, ?_⟩
  funext i
  change partVal e true t g i + partVal e false t g i = g.val i
  cases h : side e i <;> by_cases ht : i = e (true, t) ∨ i = e (false, t) <;>
    simp [partVal, h, ht]

/-- The real Σ-product of weight ℵ₁ is a sum of two locally compact subspaces exactly
when the dominating number is ℵ₁. -/
theorem iff_dominatingNumber_eq :
    At468SigmaProductRealsOmegaOneLocallyCompactSelfGrasp ↔
      CardinalCharacteristics.dominatingNumber = ℵ₁ :=
  ⟨necessary, sufficient⟩

/-- TBE-OP-4407 is expressed, in the ambient universe `ZFSet.{0}`, by a sentence of set theory (the
library's sentence for `𝔡 = ℵ₁`) that holds in one countable transitive model of ZFC and fails in
another. This certifies the independence of that sentence; the link to the topological statement
is the Lean equivalence `iff_dominatingNumber_eq`. -/
def independentOfZFC : IndependentOfZFC At468SigmaProductRealsOmegaOneLocallyCompactSelfGrasp :=
  dominatingNumberEqAleph1IndependentOfZFC.congr iff_dominatingNumber_eq.symm

end TopologyByExample.OpenProblems.Solutions.TbeOp4407
