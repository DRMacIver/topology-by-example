/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import Mathlib.MeasureTheory.Constructions.Polish.Basic
public import TopologyByExample.Theorems.PolishBiconnectedVL.HeightCoding

/-!
# `TopologyByExample.Theorems.PolishBiconnectedVL.CoanalyticInduction`

Sparse DAG bundle of 2 module(s) preserving tree sparsity for parallel builds.

This file was consolidated by Antigravity (Google's AI model) working under the
direction of David R. MacIver, who reviews it and is responsible for it.
-/

-- Source: TopologyByExample.Theorems.VidnyanszkyCoanalyticInduction
section _Consolidated_001

/-!
# Vidnyánszky's coanalytic induction principle

This file states the instance of Zoltán Vidnyánszky's transfinite induction theorem producing
coanalytic sets (Theorem 1.3 of *Transfinite inductions producing coanalytic sets*,
arXiv:1209.4267), which holds in Gödel's constructible universe `V = L`.

For an uncountable Polish space `P` and `M = ℕ → Bool` (Cantor space), we represent finite or
countably infinite sequences in `M` by elements of `ℕ → Bool × M` (where `(false, _)` denotes
an unused slot and `(true, v)` denotes an entry `v ∈ M`; this space is automatically Polish
under the product topology). Given a coanalytic relation `R ⊆ (ℕ → Bool × M) × P × M` whose
every section `{a : M | (A, p, a) ∈ R}` is cofinal in the Turing degrees — here stated with the
stronger (hence strictly weaker as an axiom) linear-slice coding condition
`∃ k m, 0 < k ∧ ∀ n, a (k * n + m) = r n`, which manifestly implies `r ≤_T a` — the principle
produces a coanalytic set `S ⊆ M` (`AnalyticSet Sᶜ`) together with a linearly ordered index
type `ι` (in `V = L`, the countable ordinals `ω₁`), a surjection `p : ι → P`, and a map
`a : ι → M` with `Set.range a = S` such that at every stage `α : ι` there is an enumeration
`A : ℕ → Bool × M` of the earlier outputs `{a β | β < α}` with `(A, p α, a α) ∈ R`.

This file was written by Antigravity (Google DeepMind's AI model) working under the
direction of David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section

open Set MeasureTheory

namespace TopologyByExample

/-- Vidnyánszky's coanalytic induction principle (Theorem 1.3 of Vidnyánszky 2014,
arXiv:1209.4267), which follows from Gödel's axiom of constructibility `V = L`. -/
def VidnyanszkyCoanalyticInduction : Prop :=
  ∀ (P : Type) [TopologicalSpace P] [PolishSpace P], ¬Countable P →
    ∀ (R : Set ((ℕ → Bool × (ℕ → Bool)) × P × (ℕ → Bool))),
      AnalyticSet Rᶜ →
      (∀ (A : ℕ → Bool × (ℕ → Bool)) (p : P) (r : ℕ → Bool),
        ∃ a : ℕ → Bool, (A, p, a) ∈ R ∧
          ∃ k m : ℕ, 0 < k ∧ ∀ n : ℕ, a (k * n + m) = r n) →
      ∃ (S : Set (ℕ → Bool)) (ι : Type) (_ : LinearOrder ι)
        (p : ι → P) (a : ι → (ℕ → Bool)),
        AnalyticSet Sᶜ ∧
        Function.Surjective p ∧
        Set.range a = S ∧
        ∀ α : ι, ∃ A : ℕ → Bool × (ℕ → Bool),
          (∀ β : ι, β < α → ∃ n : ℕ, A n = (true, a β)) ∧
          (∀ (n : ℕ) (v : ℕ → Bool), A n = (true, v) → ∃ β : ι, β < α ∧ a β = v) ∧
          (A, p α, a α) ∈ R

end TopologyByExample

end
end _Consolidated_001

-- Source: TopologyByExample.Theorems.PolishBiconnectedVL.CoanalyticInduction
section _Consolidated_002

/-!
# Coanalytic induction producing the analytic set `M₀` (Proposition 4)

This module formalises Section 3 of Vinicius de Oliveira Rodrigues,
*A Polish biconnected space without a dispersion point under `V = L`*.

Assuming `VidnyanszkyCoanalyticInduction` (which holds in `V = L`), we construct an analytic
subset `M₀ ⊆ K` containing `Cantor × Dyadic` such that:
1. For every finite `F ⊂ D` and every nonconstant binary coloring of `D \ F`, the closures
   in `K` of the two color classes meet at a point of `M₀ \ F`.
2. For every binary coloring of `D`, there is an admissible pair of graphs `J` such that
   `J.carrier ∩ M₀ = J.carrier ∩ D` and this intersection is monochromatic.

This file was written by Antigravity (Google DeepMind's AI model) working under the
direction of David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

open Set Topology Filter MeasureTheory

namespace TopologyByExample.PolishBiconnectedVL

/-- Discrete topology on `Finset ℕ` (countable discrete Polish space). -/
local instance instTopologicalSpaceFinsetNat : TopologicalSpace (Finset ℕ) := ⊥

/-- `Finset ℕ` carries the discrete topology. -/
local instance instDiscreteTopologyFinsetNat : DiscreteTopology (Finset ℕ) := ⟨rfl⟩

/-- Borel measurable space on `K`. -/
local instance instMeasurableSpaceKInd : MeasurableSpace K := borel K

/-- `K` carries its Borel measurable structure. -/
local instance instBorelSpaceKInd : BorelSpace K := ⟨rfl⟩

/-! ### Helper: Borel preimage of an analytic set is analytic -/

/-- If `f : α → β` is Borel measurable between Polish spaces and `T ⊆ β` is analytic,
then `f ⁻¹' T` is analytic. -/
private theorem analyticSet_preimage_of_measurable {α β : Type*}
    [τ : TopologicalSpace α] [PolishSpace α] [MeasurableSpace α] [BorelSpace α]
    [TopologicalSpace β] [T2Space β] [SecondCountableTopology β] [MeasurableSpace β] [BorelSpace β]
    {f : α → β} (hf : Measurable f) {T : Set β} (hT : AnalyticSet T) :
    AnalyticSet (f ⁻¹' T) := by
  obtain ⟨τ', hle, hfc, hτ'⟩ := hf.exists_continuous
  have h1 : @AnalyticSet α τ' (f ⁻¹' T) := @AnalyticSet.preimage α β τ' _ hτ' _ T hT f hfc
  simpa only [image_id] using
    @AnalyticSet.image_of_continuous α τ' α τ (f ⁻¹' T) h1 id (continuous_id_of_le hle)

/-- Binary union of analytic sets is analytic. -/
private theorem analyticSet_union {α : Type*} [TopologicalSpace α] {s t : Set α}
    (hs : AnalyticSet s) (ht : AnalyticSet t) : AnalyticSet (s ∪ t) := by
  have hEq : s ∪ t = ⋃ b : Bool, if b then t else s := by ext x; simp
  rw [hEq]
  exact AnalyticSet.iUnion fun b ↦ by cases b <;> assumption

/-! ### The parameter space `TaskParam` of finite exclusions and nonconstant colorings -/

/-- The open subset of `Finset ℕ × (ℕ → Bool)` consisting of pairs `(F, c)` where `c` is
nonconstant on `ℕ \ F`. -/
def TaskParamSet : Set (Finset ℕ × (ℕ → Bool)) :=
  {p | (∃ m ∉ p.1, p.2 m = false) ∧ (∃ n ∉ p.1, p.2 n = true)}

theorem isOpen_taskParamSet : IsOpen TaskParamSet := by
  rw [isOpen_iff_forall_mem_open]
  rintro ⟨F, c⟩ ⟨⟨m, hmF, hcm⟩, ⟨n, hnF, hcn⟩⟩
  refine ⟨({F} : Set (Finset ℕ)) ×ˢ
    (((fun c' : ℕ → Bool ↦ c' m) ⁻¹' ({false} : Set Bool)) ∩
     ((fun c' : ℕ → Bool ↦ c' n) ⁻¹' ({true} : Set Bool))),
    ?_, ?_, rfl, hcm, hcn⟩
  · rintro ⟨F', c'⟩ ⟨rfl, hm', hn'⟩
    exact ⟨⟨m, hmF, hm'⟩, ⟨n, hnF, hn'⟩⟩
  · exact (isOpen_discrete ({F} : Set (Finset ℕ))).prod
      (((isOpen_discrete ({false} : Set Bool)).preimage (continuous_apply m)).inter
       ((isOpen_discrete ({true} : Set Bool)).preimage (continuous_apply n)))

/-- The Polish space `P` of pairs `(F, c)` with `F ⊂ D` finite and `c` nonconstant on `D \ F`. -/
abbrev TaskParam := ↥TaskParamSet

/-- `TaskParam` is Polish as an open subset of the Polish space `Finset ℕ × (ℕ → Bool)`. -/
local instance instPolishSpaceTaskParam : PolishSpace TaskParam :=
  isOpen_taskParamSet.polishSpace

/-- Borel measurable space on `TaskParam`. -/
local instance instMeasurableSpaceTaskParam : MeasurableSpace TaskParam := borel TaskParam

/-- `TaskParam` carries its Borel measurable structure. -/
local instance instBorelSpaceTaskParam : BorelSpace TaskParam := ⟨rfl⟩

theorem nonempty_taskParam : Nonempty TaskParam :=
  ⟨⟨(∅, fun n ↦ decide (n ≠ 0)),
    ⟨0, Finset.notMem_empty 0, rfl⟩,
    ⟨1, Finset.notMem_empty 1, rfl⟩⟩⟩

theorem uncountable_taskParam : ¬Countable TaskParam := by
  intro hcnt
  let emb : Cantor → TaskParam := fun c ↦
    ⟨(∅, fun n ↦ match n with | 0 => false | 1 => true | k + 2 => c k),
      ⟨0, Finset.notMem_empty 0, rfl⟩,
      ⟨1, Finset.notMem_empty 1, rfl⟩⟩
  have hinj : Function.Injective emb := by
    intro c₁ c₂ hEq
    ext k
    have := congrFun (congrArg (fun p : TaskParam ↦ p.val.2) hEq) (k + 2)
    simpa [emb] using this
  have hC : Countable Cantor := hinj.countable
  obtain ⟨f, hf⟩ := exists_surjective_nat Cantor
  obtain ⟨n, hn⟩ := hf (fun k ↦ !f k k)
  have hnn := congrFun hn n
  cases h : f n n <;> simp [h] at hnn

/-! ### Borel surjection `Cantor → TaskParam × K` -/

/-- Position of the `n`-th `true` bit in `e : Cantor` (`none` if fewer than `n + 1` ones). -/
def nthTrue (e : Cantor) : ℕ → Option ℕ
  | 0 => nextOne e 0
  | n + 1 => (nthTrue e n).bind (nextOne e)

/-- Discrete measurable space on `Option ℕ`. -/
local instance instMeasurableSpaceOptionNatInd : MeasurableSpace (Option ℕ) := ⊤

theorem measurable_nthTrue (n : ℕ) : Measurable fun e : Cantor ↦ nthTrue e n := by
  induction n with
  | zero => exact measurable_nextOne 0
  | succ n ih =>
    intro s _
    have hEq : (fun e : Cantor ↦ nthTrue e (n + 1)) ⁻¹' s =
        ⋃ o ∈ s, ⋃ prev : Option ℕ,
          ((fun e ↦ nthTrue e n) ⁻¹' {prev}) ∩
          match prev with
          | none => if o = none then univ else ∅
          | some p => (fun e ↦ nextOne e p) ⁻¹' {o} := by
      ext e
      simp only [mem_preimage, mem_iUnion, mem_inter_iff, mem_singleton_iff, nthTrue]
      constructor
      · intro h
        refine ⟨(nthTrue e n).bind (nextOne e), h, nthTrue e n, rfl, ?_⟩
        cases hprev : nthTrue e n with
        | none => simp
        | some p => rfl
      · rintro ⟨o, ho, prev, hprev, h2⟩
        rw [hprev]
        cases prev with
        | none =>
          simp only [Option.bind_none]
          split_ifs at h2 with hon
          · exact hon ▸ ho
          · exact False.elim h2
        | some p =>
          simp only [Option.bind_some]
          dsimp only at h2
          rw [mem_preimage, mem_singleton_iff] at h2
          rw [h2]; exact ho
    rw [hEq]
    refine MeasurableSet.biUnion (Set.to_countable s) fun o _ ↦
      MeasurableSet.iUnion fun prev ↦ (ih (measurableSet_singleton prev)).inter ?_
    cases prev with
    | none => split_ifs <;> simp
    | some p => exact measurable_nextOne p (measurableSet_singleton o)

/-- Borel-measurable surjection `Cantor → (ℕ → ℕ)`: the `n`-th output is the gap of zeros
between the `n`-th and `(n + 1)`-th `true` bits (starting after index `0`). -/
def cantorToBaire (e : Cantor) (n : ℕ) : ℕ :=
  match n with
  | 0 => match nthTrue e 0 with | some p => p - 1 | none => 0
  | k + 1 => match nthTrue e k, nthTrue e (k + 1) with
    | some p₁, some p₂ => p₂ - p₁ - 1
    | _, _ => 0

theorem measurable_cantorToBaire : Measurable cantorToBaire := by
  refine measurable_pi_iff.mpr fun n ↦ ?_
  cases n with
  | zero =>
    exact (measurable_of_countable fun o : Option ℕ ↦
      match o with | some p => p - 1 | none => 0).comp (measurable_nthTrue 0)
  | succ k =>
    exact (measurable_of_countable fun o : Option ℕ × Option ℕ ↦
      match o.1, o.2 with | some p₁, some p₂ => p₂ - p₁ - 1 | _, _ => 0).comp
        ((measurable_nthTrue k).prodMk (measurable_nthTrue (k + 1)))

/-- Right inverse of `cantorToBaire`: encodes `f : ℕ → ℕ` as
`false, 0^(f 0), true, 0^(f 1), true, ...`. -/
def baireToCantor (f : ℕ → ℕ) : Cantor :=
  let pos : ℕ → ℕ := fun n ↦ (∑ i ∈ Finset.range (n + 1), (f i + 1))
  fun k ↦ open Classical in decide (∃ n : ℕ, pos n = k)

theorem cantorToBaire_surjective : Function.Surjective cantorToBaire := by
  classical
  intro f
  refine ⟨baireToCantor f, ?_⟩
  let pos : ℕ → ℕ := fun n ↦ ∑ i ∈ Finset.range (n + 1), (f i + 1)
  have hpos_strict : ∀ m n, m < n → pos m < pos n := by
    intro m n hmn
    have hsucc : ∀ k, pos k < pos (k + 1) := fun k ↦ by
      simp only [pos, Finset.sum_range_succ]; omega
    induction n with
    | zero => omega
    | succ n ih =>
      rcases Nat.lt_succ_iff_lt_or_eq.mp hmn with hlt | rfl
      · exact (ih hlt).trans (hsucc n)
      · exact hsucc m
  have hpos_ge : ∀ n, 1 ≤ pos n := fun n ↦ by
    have : pos 0 = f 0 + 1 := by simp [pos]
    rcases Nat.eq_zero_or_pos n with rfl | hpos
    · omega
    · have := hpos_strict 0 n hpos; omega
  have hnth : ∀ n, nthTrue (baireToCantor f) n = some (pos n) := by
    intro n
    have htrue_at : ∀ m, baireToCantor f (pos m) = true := fun m ↦ by
      simp only [baireToCantor, decide_eq_true_eq]
      exact ⟨m, rfl⟩
    induction n with
    | zero =>
      have hex : ∃ p ≥ 0 + 1, baireToCantor f p = true :=
        ⟨pos 0, hpos_ge 0, htrue_at 0⟩
      simp only [nthTrue, nextOne, dite_eq_left hex, Option.some.injEq]
      rw [Nat.find_eq_iff]
      refine ⟨⟨hpos_ge 0, htrue_at 0⟩, fun q hq ⟨_, hqt⟩ ↦ ?_⟩
      simp only [baireToCantor, decide_eq_true_eq] at hqt
      obtain ⟨m, rfl⟩ := hqt
      rcases Nat.eq_zero_or_pos m with rfl | hm
      · exact lt_irrefl _ hq
      · exact absurd (hpos_strict 0 m hm) (not_lt.mpr hq.le)
    | succ n ih =>
      have hgt : pos (n + 1) ≥ pos n + 1 := hpos_strict n (n + 1) (Nat.lt_succ_self n)
      have hex : ∃ p ≥ pos n + 1, baireToCantor f p = true :=
        ⟨pos (n + 1), hgt, htrue_at (n + 1)⟩
      simp only [nthTrue, ih, Option.bind_some, nextOne, dite_eq_left hex, Option.some.injEq]
      rw [Nat.find_eq_iff]
      refine ⟨⟨hgt, htrue_at (n + 1)⟩, fun q hq ⟨hq1, hqt⟩ ↦ ?_⟩
      simp only [baireToCantor, decide_eq_true_eq] at hqt
      obtain ⟨m, rfl⟩ := hqt
      by_cases hm : m ≤ n
      · have hle : pos m ≤ pos n := by
          rcases eq_or_lt_of_le hm with rfl | hlt
          · exact le_rfl
          · exact (hpos_strict m n hlt).le
        have hq1' : pos n + 1 ≤ pos m := hq1
        omega
      · have hge : n + 1 ≤ m := by omega
        have hle : pos (n + 1) ≤ pos m := by
          rcases eq_or_lt_of_le hge with rfl | hlt
          · exact le_rfl
          · exact (hpos_strict (n + 1) m hlt).le
        exact absurd hq (not_lt.mpr hle)
  ext n
  cases n with
  | zero =>
    have h0 : pos 0 = f 0 + 1 := by simp [pos]
    simp only [cantorToBaire, hnth 0, h0]
    omega
  | succ k =>
    have hsucc : pos (k + 1) = pos k + (f (k + 1) + 1) := by
      simp only [pos, Finset.sum_range_succ]
    simp only [cantorToBaire, hnth k, hnth (k + 1), hsucc]
    omega

/-- A fixed Borel-measurable surjection `Cantor → TaskParam × K`. -/
def decodeEven : Cantor → TaskParam × K :=
  haveI : Nonempty TaskParam := nonempty_taskParam
  (PolishSpace.exists_nat_nat_continuous_surjective (TaskParam × K)).choose ∘ cantorToBaire

theorem measurable_decodeEven : Measurable decodeEven := by
  have : Nonempty TaskParam := nonempty_taskParam
  exact ((PolishSpace.exists_nat_nat_continuous_surjective
    (TaskParam × K)).choose_spec.1.measurable).comp measurable_cantorToBaire

theorem decodeEven_surjective : Function.Surjective decodeEven := by
  have : Nonempty TaskParam := nonempty_taskParam
  exact (PolishSpace.exists_nat_nat_continuous_surjective (TaskParam × K)).choose_spec.2.comp
    cantorToBaire_surjective

/-- The task parameter `p(a)` decoded from the even bits of `a : Cantor`. -/
def pOf (a : Cantor) : TaskParam :=
  (decodeEven fun n ↦ a (2 * n)).1

/-- The point `k(a) ∈ K` decoded from the even bits of `a : Cantor`. -/
def kOf (a : Cantor) : K :=
  (decodeEven fun n ↦ a (2 * n)).2

theorem measurable_pOf : Measurable pOf :=
  measurable_fst.comp
    (measurable_decodeEven.comp (measurable_pi_iff.mpr fun n ↦ measurable_pi_apply (2 * n)))

theorem measurable_kOf : Measurable kOf :=
  measurable_snd.comp
    (measurable_decodeEven.comp (measurable_pi_iff.mpr fun n ↦ measurable_pi_apply (2 * n)))

/-! ### Height extraction and the countable set `L(u)` -/

/-- Height of `u ∈ K` in `(0, 1)` when `u ∈ range openChart`, and `0` otherwise. -/
def heightOf (u : K) : ℝ :=
  open Classical in
  if h : u ∈ range openChart then (h.choose.2).val else 0

theorem heightOf_openChart (x : Cantor) (t : Set.Ioo (0 : ℝ) 1) :
    heightOf (openChart (x, t)) = t.val := by
  classical
  have hmem : openChart (x, t) ∈ range openChart := mem_range_self (x, t)
  simp only [heightOf, dite_eq_left hmem]
  exact congrArg (fun p : Cantor × Set.Ioo (0 : ℝ) 1 ↦ p.2.val)
    (openChart_injective hmem.choose_spec)

theorem measurable_heightOf : Measurable heightOf := by
  classical
  have hopen : IsOpen (range openChart) := isOpenEmbedding_openChart.isOpen_range
  intro s hs
  have hEq : heightOf ⁻¹' s =
      (openChart '' ((univ : Set Cantor) ×ˢ (Subtype.val ⁻¹' s))) ∪
      ((range openChart)ᶜ ∩ if (0 : ℝ) ∈ s then univ else ∅) := by
    ext u
    simp only [mem_preimage, mem_union, mem_image, mem_prod, mem_univ, true_and, mem_inter_iff,
      mem_compl_iff, Prod.exists]
    by_cases hu : u ∈ range openChart
    · obtain ⟨⟨x, t⟩, rfl⟩ := hu
      simp only [heightOf_openChart, mem_range_self, not_true_eq_false, false_and, or_false]
      constructor
      · intro ht; exact ⟨x, t, ht, rfl⟩
      · rintro ⟨x', t', ht', hEq⟩
        have htEq : t' = t := congrArg Prod.snd (openChart_injective hEq)
        rwa [← htEq]
    · have h0 : heightOf u = 0 := by simp [heightOf, hu]
      have hnotImg : ¬∃ x t, t.val ∈ s ∧ openChart (x, t) = u := by
        rintro ⟨x, t, _, rfl⟩; exact hu (mem_range_self (x, t))
      simp only [h0, hnotImg, false_or, hu, not_false_eq_true, true_and]
      split_ifs with h0s <;> simp [h0s]
  rw [hEq]
  refine MeasurableSet.union ?_ ?_
  · exact isOpenEmbedding_openChart.measurableEmbedding.measurableSet_image.mpr
      (MeasurableSet.univ.prod (hs.preimage continuous_subtypeVal.measurable))
  · refine hopen.measurableSet.compl.inter ?_
    split_ifs <;> simp

/-- The countable set `L(u) ⊆ Cantor` of codes decoded from the height of `u`. -/
def LSet (u : K) : Set Cantor :=
  {a | u ∈ range openChart ∧ ∃ j : ℕ, heightOf u ∈ decoderDom j ∧ decoder j (heightOf u) = a}

theorem countable_LSet (u : K) : (LSet u).Countable := by
  refine (Set.countable_range (fun j : ℕ ↦ decoder j (heightOf u))).mono ?_
  rintro a ⟨_, j, _, rfl⟩
  exact mem_range_self j

theorem measurableSet_mem_LSet : MeasurableSet {p : Cantor × K | p.1 ∈ LSet p.2} := by
  have hEq : {p : Cantor × K | p.1 ∈ LSet p.2} =
      (Prod.snd ⁻¹' range openChart) ∩
      ⋃ j : ℕ, (Prod.snd ⁻¹' (heightOf ⁻¹' decoderDom j)) ∩
        ((fun p : Cantor × K ↦ (decoder j (heightOf p.2), p.1)) ⁻¹' diagonal Cantor) := by
    ext ⟨a, u⟩
    simp [LSet, mem_diagonal_iff]
  rw [hEq]
  refine (isOpenEmbedding_openChart.isOpen_range.measurableSet.preimage measurable_snd).inter ?_
  refine MeasurableSet.iUnion fun j ↦ ?_
  refine ((measurableSet_decoderDom j).preimage (measurable_heightOf.comp measurable_snd)).inter ?_
  exact isClosed_diagonal.measurableSet.preimage
    ((((measurable_decoder j).comp measurable_heightOf).comp measurable_snd).prodMk measurable_fst)

/-! ### The Borel induction relation `indRel` -/

/-- The relation `ℛ(A, p, a)` of Proposition 4 in `(ℕ → Bool × Cantor) × TaskParam × Cantor`. -/
def indRel : Set ((ℕ → Bool × Cantor) × TaskParam × Cantor) :=
  {t |
    let A := t.1
    let p := t.2.1
    let a := t.2.2
    pOf a = p ∧
    kOf a ∈ closure {u | ∃ n ∉ p.val.1, p.val.2 n = false ∧ u = markedPt n} ∧
    kOf a ∈ closure {u | ∃ n ∉ p.val.1, p.val.2 n = true ∧ u = markedPt n} ∧
    (∀ n ∈ p.val.1, kOf a ≠ markedPt n) ∧
    (∀ m : ℕ, (A m).1 = true → kOf a ∉ (codePair (A m).2 (pOf (A m).2).val.2).carrier \ D) ∧
    a ∉ LSet (kOf a) ∧
    (∀ m : ℕ, (A m).1 = true → a ∉ LSet (kOf (A m).2))}

/-- Borel measurability of `indRel` (hence `AnalyticSet indRelᶜ`). -/
theorem measurableSet_indRel : MeasurableSet indRel := by
  let T := (ℕ → Bool × Cantor) × TaskParam × Cantor
  have hmA : Measurable (fun t : T ↦ t.1) := measurable_fst
  have hmp : Measurable (fun t : T ↦ t.2.1) := measurable_fst.comp measurable_snd
  have hma : Measurable (fun t : T ↦ t.2.2) := measurable_snd.comp measurable_snd
  have hmp_a : Measurable (fun t : T ↦ pOf t.2.2) := measurable_pOf.comp hma
  have hmk_a : Measurable (fun t : T ↦ kOf t.2.2) := measurable_kOf.comp hma
  have h1 : MeasurableSet {t : T | pOf t.2.2 = t.2.1} :=
    isClosed_diagonal.measurableSet.preimage (hmp_a.prodMk hmp)
  have hclos : ∀ b : Bool,
      MeasurableSet {t : T | kOf t.2.2 ∈
        closure {u | ∃ n ∉ t.2.1.val.1, t.2.1.val.2 n = b ∧ u = markedPt n}} := by
    intro b
    obtain ⟨B, hBcnt, _, hBbasis⟩ := TopologicalSpace.exists_countable_basis K
    have hEq : {t : T | kOf t.2.2 ∈
          closure {u | ∃ n ∉ t.2.1.val.1, t.2.1.val.2 n = b ∧ u = markedPt n}} =
        ⋂ U ∈ B,
          ((fun t : T ↦ kOf t.2.2) ⁻¹' Uᶜ) ∪
          ⋃ (n : ℕ) (_ : markedPt n ∈ U),
            {t : T | n ∉ t.2.1.val.1 ∧ t.2.1.val.2 n = b} := by
      ext t
      simp only [mem_ofPred_eq, mem_iInter, mem_union, mem_preimage, mem_compl_iff, mem_iUnion]
      constructor
      · intro hcl U hUB
        by_cases hkU : kOf t.2.2 ∈ U
        · right
          obtain ⟨u, huU, n, hnF, hcb, rfl⟩ :=
            mem_closure_iff.mp hcl U (hBbasis.isOpen hUB) hkU
          exact ⟨n, huU, hnF, hcb⟩
        · left; exact hkU
      · intro h
        rw [mem_closure_iff]
        intro V hVo hkV
        obtain ⟨U, hUB, hkU, hUV⟩ := hBbasis.isOpen_iff.mp hVo (kOf t.2.2) hkV
        rcases h U hUB with hnot | ⟨n, hnU, hnF, hcb⟩
        · exact absurd hkU hnot
        · exact ⟨markedPt n, hUV hnU, n, hnF, hcb, rfl⟩
    rw [hEq]
    refine MeasurableSet.biInter hBcnt fun U hUB ↦ ?_
    refine ((hBbasis.isOpen hUB).measurableSet.compl.preimage hmk_a).union ?_
    refine MeasurableSet.iUnion fun n ↦ MeasurableSet.iUnion fun _ ↦ ?_
    have hF_meas : Measurable (fun t : T ↦ t.2.1.val.1) :=
      (continuous_fst.comp continuous_subtypeVal).measurable.comp hmp
    have hc_meas : Measurable (fun t : T ↦ t.2.1.val.2 n) :=
      ((continuous_apply n).comp (continuous_snd.comp continuous_subtypeVal)).measurable.comp hmp
    have hset : {t : T | n ∉ t.2.1.val.1 ∧ t.2.1.val.2 n = b} =
        ((fun t : T ↦ t.2.1.val.1) ⁻¹' {F : Finset ℕ | n ∉ F}) ∩
        ((fun t : T ↦ t.2.1.val.2 n) ⁻¹' {b}) := by ext t; simp
    rw [hset]
    exact ((isOpen_discrete _).measurableSet.preimage hF_meas).inter
      ((measurableSet_singleton b).preimage hc_meas)
  have h4 : MeasurableSet {t : T | ∀ n ∈ t.2.1.val.1, kOf t.2.2 ≠ markedPt n} := by
    have hEq : {t : T | ∀ n ∈ t.2.1.val.1, kOf t.2.2 ≠ markedPt n} =
        ⋂ n : ℕ,
          ((fun t : T ↦ t.2.1.val.1) ⁻¹' {F : Finset ℕ | n ∉ F}) ∪
          ((fun t : T ↦ kOf t.2.2) ⁻¹' ({markedPt n}ᶜ)) := by
      ext t
      simp only [mem_ofPred_eq, mem_iInter, mem_union, mem_preimage, mem_compl_iff,
        mem_singleton_iff]
      constructor
      · intro h n
        by_cases hn : n ∈ t.2.1.val.1
        · right; exact h n hn
        · left; exact hn
      · intro h n hn
        rcases h n with hnot | hne
        · exact absurd hn hnot
        · exact hne
    rw [hEq]
    have hF_meas : Measurable (fun t : T ↦ t.2.1.val.1) :=
      (continuous_fst.comp continuous_subtypeVal).measurable.comp hmp
    exact MeasurableSet.iInter fun n ↦
      ((isOpen_discrete _).measurableSet.preimage hF_meas).union
        ((measurableSet_singleton (markedPt n)).compl.preimage hmk_a)
  have h5 : MeasurableSet {t : T | ∀ m : ℕ, (t.1 m).1 = true →
      kOf t.2.2 ∉ (codePair (t.1 m).2 (pOf (t.1 m).2).val.2).carrier \ D} := by
    have hEq : {t : T | ∀ m : ℕ, (t.1 m).1 = true →
          kOf t.2.2 ∉ (codePair (t.1 m).2 (pOf (t.1 m).2).val.2).carrier \ D} =
        ⋂ m : ℕ,
          ((fun t : T ↦ (t.1 m).1) ⁻¹' {false}) ∪
          ({t : T | kOf t.2.2 ∈ (codePair (t.1 m).2 (pOf (t.1 m).2).val.2).carrier} ∩
            ((fun t : T ↦ kOf t.2.2) ⁻¹' Dᶜ))ᶜ := by
      ext t
      simp only [mem_ofPred_eq, mem_iInter, mem_union, mem_preimage, mem_singleton_iff,
        mem_compl_iff, mem_inter_iff, Set.mem_sdiff]
      constructor
      · intro h m
        cases hm : (t.1 m).1
        · left; rfl
        · right; exact h m hm
      · intro h m hm
        rcases h m with hfalse | hnot
        · rw [hm] at hfalse; exact absurd hfalse (by decide)
        · exact hnot
    rw [hEq]
    refine MeasurableSet.iInter fun m ↦ ?_
    have hm_flag : Measurable (fun t : T ↦ (t.1 m).1) :=
      measurable_fst.comp ((measurable_pi_apply m).comp hmA)
    have hm_v : Measurable (fun t : T ↦ (t.1 m).2) :=
      measurable_snd.comp ((measurable_pi_apply m).comp hmA)
    have hm_cv : Measurable (fun t : T ↦ (pOf (t.1 m).2).val.2) :=
      (continuous_snd.comp continuous_subtypeVal).measurable.comp (measurable_pOf.comp hm_v)
    have hJ_meas : MeasurableSet {t : T |
        kOf t.2.2 ∈ (codePair (t.1 m).2 (pOf (t.1 m).2).val.2).carrier} :=
      measurableSet_mem_codePair.preimage ((hm_v.prodMk hm_cv).prodMk hmk_a)
    exact ((measurableSet_singleton false).preimage hm_flag).union
      (hJ_meas.inter (countable_D.measurableSet.compl.preimage hmk_a)).compl
  have h6 : MeasurableSet {t : T | t.2.2 ∉ LSet (kOf t.2.2)} :=
    (measurableSet_mem_LSet.preimage (hma.prodMk hmk_a)).compl
  have h7 : MeasurableSet {t : T | ∀ m : ℕ, (t.1 m).1 = true →
      t.2.2 ∉ LSet (kOf (t.1 m).2)} := by
    have hEq : {t : T | ∀ m : ℕ, (t.1 m).1 = true → t.2.2 ∉ LSet (kOf (t.1 m).2)} =
        ⋂ m : ℕ,
          ((fun t : T ↦ (t.1 m).1) ⁻¹' {false}) ∪
          ((fun t : T ↦ (t.2.2, kOf (t.1 m).2)) ⁻¹' {p : Cantor × K | p.1 ∈ LSet p.2})ᶜ := by
      ext t
      simp only [mem_ofPred_eq, mem_iInter, mem_union, mem_preimage, mem_singleton_iff,
        mem_compl_iff]
      constructor
      · intro h m
        cases hm : (t.1 m).1
        · left; rfl
        · right; exact h m hm
      · intro h m hm
        rcases h m with hfalse | hnot
        · rw [hm] at hfalse; exact absurd hfalse (by decide)
        · exact hnot
    rw [hEq]
    refine MeasurableSet.iInter fun m ↦ ?_
    have hm_flag : Measurable (fun t : T ↦ (t.1 m).1) :=
      measurable_fst.comp ((measurable_pi_apply m).comp hmA)
    have hm_kv : Measurable (fun t : T ↦ kOf (t.1 m).2) :=
      measurable_kOf.comp (measurable_snd.comp ((measurable_pi_apply m).comp hmA))
    exact ((measurableSet_singleton false).preimage hm_flag).union
      (measurableSet_mem_LSet.preimage (hma.prodMk hm_kv)).compl
  have hAll : indRel =
      {t : T | pOf t.2.2 = t.2.1} ∩
      {t : T | kOf t.2.2 ∈
        closure {u | ∃ n ∉ t.2.1.val.1, t.2.1.val.2 n = false ∧ u = markedPt n}} ∩
      {t : T | kOf t.2.2 ∈
        closure {u | ∃ n ∉ t.2.1.val.1, t.2.1.val.2 n = true ∧ u = markedPt n}} ∩
      {t : T | ∀ n ∈ t.2.1.val.1, kOf t.2.2 ≠ markedPt n} ∩
      {t : T | ∀ m : ℕ, (t.1 m).1 = true →
        kOf t.2.2 ∉ (codePair (t.1 m).2 (pOf (t.1 m).2).val.2).carrier \ D} ∩
      {t : T | t.2.2 ∉ LSet (kOf t.2.2)} ∩
      {t : T | ∀ m : ℕ, (t.1 m).1 = true → t.2.2 ∉ LSet (kOf (t.1 m).2)} := by
    ext t
    simp only [indRel, mem_inter_iff, and_assoc]
    rfl
  rw [hAll]
  exact (((((h1.inter (hclos false)).inter (hclos true)).inter h4).inter h5).inter h6).inter h7

/-! ### Cofinality of `indRel` -/

theorem indRel_cofinal (A : ℕ → Bool × Cantor) (p : TaskParam) (r : Cantor) :
    ∃ a : Cantor, (A, p, a) ∈ indRel ∧
      ∃ k m : ℕ, 0 < k ∧ ∀ n : ℕ, a (k * n + m) = r n := by
  let pairs : ℕ → AdmissiblePair := fun m ↦
    codePair (A m).2 (pOf (A m).2).val.2
  let Fset : Set K := markedPt '' (p.val.1 : Set ℕ)
  have hFfin : Fset.Finite := p.val.1.finite_toSet.image markedPt
  let cD : D → Bool := fun d ↦ p.val.2 d.property.choose
  have hcD_marked : ∀ n : ℕ, cD ⟨markedPt n, mem_range_self n⟩ = p.val.2 n := fun n ↦ by
    simp only [cD]
    exact congrArg p.val.2 (markedPt_injective (mem_range_self n).choose_spec)
  have hne0 : ∃ d : D, d.val ∉ Fset ∧ cD d = false := by
    obtain ⟨m, hmF, hcm⟩ := p.property.1
    refine ⟨⟨markedPt m, mem_range_self m⟩, ?_, by rw [hcD_marked]; exact hcm⟩
    rintro ⟨n, hnF, hEq⟩
    exact hmF (markedPt_injective hEq ▸ hnF)
  have hne1 : ∃ d : D, d.val ∉ Fset ∧ cD d = true := by
    obtain ⟨n, hnF, hcn⟩ := p.property.2
    refine ⟨⟨markedPt n, mem_range_self n⟩, ?_, by rw [hcD_marked]; exact hcn⟩
    rintro ⟨m, hmF, hEq⟩
    exact hnF (markedPt_injective hEq ▸ hmF)
  obtain ⟨k, ⟨hk_cl0, hk_cl1⟩, hk_notF, hk_avoid⟩ :=
    exists_mixing_point_avoiding pairs hFfin cD hne0 hne1
  obtain ⟨e, he⟩ := decodeEven_surjective (p, k)
  let aOf : Cantor → Cantor := fun w i ↦
    if i % 2 = 0 then e (i / 2)
    else if i % 4 = 1 then r (i / 4)
    else w (i / 4)
  have haOf_inj : Function.Injective aOf := by
    intro w₁ w₂ hEq
    ext n
    have h := congrFun hEq (4 * n + 3)
    have h1 : (4 * n + 3) % 2 ≠ 0 := by omega
    have h2 : (4 * n + 3) % 4 ≠ 1 := by omega
    have h3 : (4 * n + 3) / 4 = n := by omega
    simpa [aOf, h1, h2, h3] using h
  let forbidden : Set Cantor :=
    LSet k ∪ ⋃ m : ℕ, LSet (kOf (A m).2)
  have hforb_cnt : forbidden.Countable :=
    (countable_LSet k).union (Set.countable_iUnion fun m ↦ countable_LSet (kOf (A m).2))
  have hex_w : ∃ w : Cantor, aOf w ∉ forbidden := by
    by_contra hall
    push Not at hall
    have : Countable forbidden := hforb_cnt.to_subtype
    have hC_cnt : Countable Cantor :=
      Function.Injective.countable
        (f := fun w : Cantor ↦ (⟨aOf w, hall w⟩ : forbidden))
        (fun w₁ w₂ h ↦ haOf_inj (congrArg Subtype.val h))
    obtain ⟨f, hf⟩ := exists_surjective_nat Cantor
    obtain ⟨n, hn⟩ := hf (fun j ↦ !f j j)
    have hnn := congrFun hn n
    cases h : f n n <;> simp [h] at hnn
  obtain ⟨w, hw⟩ := hex_w
  refine ⟨aOf w, ?_, 4, 1, by omega, fun n ↦ ?_⟩
  · have heven : (fun n ↦ aOf w (2 * n)) = e := by
      ext n
      have hdiv : 2 * n / 2 = n := Nat.mul_div_right n (by omega)
      simp only [aOf, Nat.mul_mod_right, ↓reduceIte, hdiv]
    have hp_eq : pOf (aOf w) = p := by simp [pOf, heven, he]
    have hk_eq : kOf (aOf w) = k := by simp [kOf, heven, he]
    have hsub_col : ∀ b : Bool,
        {u | ∃ h : u ∈ D, u ∉ Fset ∧ cD ⟨u, h⟩ = b} ⊆
          {u | ∃ n ∉ p.val.1, p.val.2 n = b ∧ u = markedPt n} := by
      rintro b u ⟨⟨n, rfl⟩, hnF, hcb⟩
      refine ⟨n, fun hn ↦ hnF ⟨n, hn, rfl⟩, ?_, rfl⟩
      rwa [hcD_marked] at hcb
    refine ⟨hp_eq, ?_, ?_, ?_, ?_, ?_, ?_⟩
    · rw [hk_eq]; exact closure_mono (hsub_col false) hk_cl0
    · rw [hk_eq]; exact closure_mono (hsub_col true) hk_cl1
    · intro n hnF hEq
      rw [hk_eq] at hEq
      exact hk_notF ⟨n, hnF, hEq.symm⟩
    · intro m _
      rw [hk_eq]
      exact hk_avoid m
    · rw [hk_eq]
      intro hmem
      exact hw (Or.inl hmem)
    · intro m _ hmem
      exact hw (Or.inr (Set.mem_iUnion.mpr ⟨m, hmem⟩))
  · have h1 : (4 * n + 1) % 2 ≠ 0 := by omega
    have h2 : (4 * n + 1) % 4 = 1 := by omega
    have h3 : (4 * n + 1) / 4 = n := by omega
    simp [aOf, h1, h2, h3]

/-! ### Proposition 4: Existence of the analytic set `M₀` -/

/-- Proposition 4 of Rodrigues (*A Polish biconnected space without a dispersion point under
`V = L`*): assuming `VidnyanszkyCoanalyticInduction`, there exists an analytic subset `M₀ ⊆ K`
containing `Cantor × Dyadic` with both mixing and monochromatic-pair properties. -/
theorem exists_analytic_M0 (hV : VidnyanszkyCoanalyticInduction) :
    ∃ M₀ : Set K,
      AnalyticSet M₀ ∧
      (∀ (x : Cantor) (q : DyadicPt),
        openChart (x, ⟨q.val, q.property.1, q.property.2.1⟩) ∈ M₀) ∧
      (∀ (F : Finset ℕ) (c : ℕ → Bool),
        (∃ m ∉ F, c m = false) → (∃ n ∉ F, c n = true) →
        ∃ k ∈ M₀,
          (∀ n ∈ F, k ≠ markedPt n) ∧
          k ∈ closure {u | ∃ n ∉ F, c n = false ∧ u = markedPt n} ∧
          k ∈ closure {u | ∃ n ∉ F, c n = true ∧ u = markedPt n}) ∧
      (∀ c : ℕ → Bool,
        ∃ J : AdmissiblePair,
          J.carrier ∩ M₀ = J.carrier ∩ D ∧
          ∃ b : Bool, ∀ n : ℕ, markedPt n ∈ J.carrier → c n = b) := by
  obtain ⟨S, ι, hlin, pSeq, aSeq, hS_coan, hp_surj, ha_range, hstage⟩ :=
    hV TaskParam uncountable_taskParam indRel measurableSet_indRel.compl.analyticSet indRel_cofinal
  let _ : LinearOrder ι := hlin
  let Rexcl : Set K := ⋃ a ∈ S, (codePair a (pOf a).val.2).carrier \ D
  let M₀ : Set K := Rexclᶜ
  refine ⟨M₀, ?_, ?_, ?_, ?_⟩
  · -- Analyticity of `M₀ = Rexclᶜ`.
    have hEq : M₀ =
        (range openChart)ᶜ ∪ D ∪
        ⋂ j : ℕ,
          (heightOf ⁻¹' decoderDom j)ᶜ ∪
          ((decoder j ∘ heightOf) ⁻¹' Sᶜ) ∪
          {u : K | u ∉ (codePair (decoder j (heightOf u))
            (pOf (decoder j (heightOf u))).val.2).carrier} := by
      ext u
      simp only [M₀, Rexcl, mem_compl_iff, mem_iUnion, Set.mem_sdiff, not_exists, not_and,
        mem_union, mem_iInter, mem_preimage, Function.comp_apply, mem_ofPred_eq]
      constructor
      · intro hu
        by_cases hch : u ∈ range openChart
        · by_cases huD : u ∈ D
          · exact Or.inl (Or.inr huD)
          · right
            intro j
            by_cases hdom : heightOf u ∈ decoderDom j
            · by_cases hS : decoder j (heightOf u) ∈ S
              · right
                intro hmemJ
                exact hu (decoder j (heightOf u)) hS hmemJ huD
              · exact Or.inl (Or.inr hS)
            · exact Or.inl (Or.inl hdom)
        · exact Or.inl (Or.inl hch)
      · intro h a haS huJ
        by_contra huNotD
        rcases h with (hnotCh | huD) | hall
        · rcases huJ with ⟨x, rfl⟩ | ⟨x, rfl⟩
          · exact hnotCh (mem_range_self _)
          · exact hnotCh (mem_range_self _)
        · exact huNotD huD
        · obtain ⟨⟨x, t⟩, rfl⟩ : u ∈ range openChart := by
            rcases huJ with ⟨x, rfl⟩ | ⟨x, rfl⟩ <;> exact mem_range_self _
          obtain ⟨j, hjdom, hjdec⟩ := exists_decoder_of_mem_codePair_sdiff_D ⟨huJ, huNotD⟩
          rcases hall j with (hnotDom | hnotS) | hnotJ
          · rw [heightOf_openChart] at hnotDom; exact hnotDom hjdom
          · rw [heightOf_openChart, hjdec] at hnotS; exact hnotS haS
          · rw [heightOf_openChart, hjdec] at hnotJ; exact hnotJ huJ
    rw [hEq]
    refine analyticSet_union
      (analyticSet_union isOpenEmbedding_openChart.isOpen_range.measurableSet.compl.analyticSet
        countable_D.measurableSet.analyticSet) ?_
    refine AnalyticSet.iInter fun j ↦ ?_
    refine analyticSet_union (analyticSet_union
      ((measurableSet_decoderDom j).preimage measurable_heightOf).compl.analyticSet
      (analyticSet_preimage_of_measurable ((measurable_decoder j).comp measurable_heightOf)
        hS_coan)) ?_
    have hm_dec : Measurable (fun u : K ↦ decoder j (heightOf u)) :=
      (measurable_decoder j).comp measurable_heightOf
    have hm_col : Measurable (fun u : K ↦ (pOf (decoder j (heightOf u))).val.2) :=
      (continuous_snd.comp continuous_subtypeVal).measurable.comp (measurable_pOf.comp hm_dec)
    exact (measurableSet_mem_codePair.preimage
      ((hm_dec.prodMk hm_col).prodMk measurable_id)).compl.analyticSet
  · -- `Cantor × Dyadic ⊆ M₀` (all excluded heights are irrational).
    intro x q ⟨_, ⟨a, rfl⟩, ⟨_, ⟨haS, rfl⟩, ⟨huJ, huNotD⟩⟩⟩
    have hirr : Irrational q.val := by
      rcases huJ with ⟨y, hy⟩ | ⟨y, hy⟩
      · have hht : (codePair a (pOf a).val.2).g₀ y = ⟨q.val, q.property.1, q.property.2.1⟩ :=
          congrArg Prod.snd (openChart_injective hy)
        have hnotD' : openChart (y.val, (codePair a (pOf a).val.2).g₀ y) ∉ D := by
          change openChart (y.val, (codePair a (pOf a).val.2).g₀ y) = _ at hy
          rw [hy]; exact huNotD
        have := ((codePair a (pOf a).val.2).irrational_unmarked y).1 hnotD'
        rwa [hht] at this
      · have hht : (codePair a (pOf a).val.2).g₁ y = ⟨q.val, q.property.1, q.property.2.1⟩ :=
          congrArg Prod.snd (openChart_injective hy)
        have hnotD' : openChart (y.val, (codePair a (pOf a).val.2).g₁ y) ∉ D := by
          change openChart (y.val, (codePair a (pOf a).val.2).g₁ y) = _ at hy
          rw [hy]; exact huNotD
        have := ((codePair a (pOf a).val.2).irrational_unmarked y).2 hnotD'
        rwa [hht] at this
    obtain ⟨_, _, k, m, hq⟩ := q.property
    exact hirr ⟨(m : ℚ) / (2 : ℚ) ^ k, by push_cast; exact hq.symm⟩
  · -- Property (1): mixing point in `M₀ \ F`.
    intro F c hne0 hne1
    let p : TaskParam := ⟨(F, c), hne0, hne1⟩
    obtain ⟨α, hα⟩ := hp_surj p
    obtain ⟨Aα, hAα_lt, _, hRα⟩ := hstage α
    rw [hα] at hRα
    refine ⟨kOf (aSeq α), ?_, hRα.2.2.2.1, hRα.2.1, hRα.2.2.1⟩
    rintro ⟨_, ⟨v, rfl⟩, ⟨_, ⟨hvS, rfl⟩, hmem⟩⟩
    rw [← ha_range] at hvS
    obtain ⟨β, rfl⟩ := hvS
    rcases lt_trichotomy β α with hlt | hEq | hgt
    · obtain ⟨m, hm⟩ := hAα_lt β hlt
      have h5 := hRα.2.2.2.2.1 m
      dsimp only at h5
      rw [hm] at h5
      exact h5 rfl hmem
    · subst hEq
      obtain ⟨⟨x, t⟩, hEq⟩ : kOf (aSeq β) ∈ range openChart := by
        rcases hmem.1 with ⟨x, hx⟩ | ⟨x, hx⟩ <;> exact ⟨_, hx⟩
      obtain ⟨j, hjdom, hjdec⟩ := exists_decoder_of_mem_codePair_sdiff_D (hEq ▸ hmem)
      exact hRα.2.2.2.2.2.1 ⟨⟨(x, t), hEq⟩, j, by rw [← hEq, heightOf_openChart]; exact hjdom,
        by rw [← hEq, heightOf_openChart]; exact hjdec⟩
    · obtain ⟨Aβ, hAβ_lt, _, hRβ⟩ := hstage β
      obtain ⟨m, hm⟩ := hAβ_lt α hgt
      have h7 := hRβ.2.2.2.2.2.2 m
      dsimp only at h7
      rw [hm] at h7
      obtain ⟨⟨x, t⟩, hEq⟩ : kOf (aSeq α) ∈ range openChart := by
        rcases hmem.1 with ⟨x, hx⟩ | ⟨x, hx⟩ <;> exact ⟨_, hx⟩
      obtain ⟨j, hjdom, hjdec⟩ := exists_decoder_of_mem_codePair_sdiff_D (hEq ▸ hmem)
      exact h7 rfl ⟨⟨(x, t), hEq⟩, j, by rw [← hEq, heightOf_openChart]; exact hjdom,
        by rw [← hEq, heightOf_openChart]; exact hjdec⟩
  · -- Property (2): monochromatic admissible pair with `J.carrier ∩ M₀ = J.carrier ∩ D`.
    intro c
    by_cases hnonconst : (∃ m : ℕ, c m = false) ∧ (∃ n : ℕ, c n = true)
    · let p : TaskParam :=
        ⟨(∅, c),
          ⟨hnonconst.1.choose, Finset.notMem_empty _, hnonconst.1.choose_spec⟩,
          ⟨hnonconst.2.choose, Finset.notMem_empty _, hnonconst.2.choose_spec⟩⟩
      obtain ⟨α, hα⟩ := hp_surj p
      obtain ⟨_, _, _, hRα⟩ := hstage α
      rw [hα] at hRα
      have haS : aSeq α ∈ S := ha_range ▸ mem_range_self α
      have hpc : (pOf (aSeq α)).val.2 = c := congrArg (fun q : TaskParam ↦ q.val.2) hRα.1
      refine ⟨codePair (aSeq α) c, ?_, chosenColor c, codePair_monochromatic (aSeq α) c⟩
      ext u
      simp only [mem_inter_iff, M₀, Rexcl, mem_compl_iff, mem_iUnion, Set.mem_sdiff,
        not_exists, not_and]
      constructor
      · rintro ⟨huJ, huM⟩
        refine ⟨huJ, ?_⟩
        by_contra huNotD
        exact huM (aSeq α) haS (hpc.symm ▸ huJ) huNotD
      · rintro ⟨huJ, huD⟩
        exact ⟨huJ, fun _ _ _ huNotD ↦ huNotD huD⟩
    · obtain ⟨p₀⟩ := nonempty_taskParam
      obtain ⟨α, _⟩ := hp_surj p₀
      have haS : aSeq α ∈ S := ha_range ▸ mem_range_self α
      let J := codePair (aSeq α) (pOf (aSeq α)).val.2
      refine ⟨J, ?_, c 0, fun n _ ↦ ?_⟩
      · ext u
        simp only [mem_inter_iff, M₀, Rexcl, mem_compl_iff, mem_iUnion, Set.mem_sdiff,
          not_exists, not_and]
        constructor
        · rintro ⟨huJ, huM⟩
          refine ⟨huJ, ?_⟩
          by_contra huNotD
          exact huM (aSeq α) haS huJ huNotD
        · rintro ⟨huJ, huD⟩
          exact ⟨huJ, fun _ _ _ huNotD ↦ huNotD huD⟩
      · cases h0 : c 0 <;> cases hn : c n
        · rfl
        · exact absurd ⟨⟨0, h0⟩, ⟨n, hn⟩⟩ hnonconst
        · exact absurd ⟨⟨n, hn⟩, ⟨0, h0⟩⟩ hnonconst
        · rfl

end TopologyByExample.PolishBiconnectedVL

end
end _Consolidated_002
