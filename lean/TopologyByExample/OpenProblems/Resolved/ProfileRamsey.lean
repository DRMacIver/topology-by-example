/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.OpenProblems.PorterWoodsMonkSetTheory
public import TopologyByExample.Theorems.DescriptiveSetTheory.VidnyanszkyFromL
import all TopologyByExample.OpenProblems.Resolved.ProfileCoanalytic
import TopologyByExample.Crosswalk.AssertDecl
import Mathlib.Tactic

/-!
# A non-Ramsey Δ¹₂ set under constructibility

Choose two fresh infinite subsets of each infinite set. Record in a
coanalytic code the input, both choices, and whether the input has
already appeared as a first choice. No later first choice can equal
this input. Thus the first choices and their complement are both
projections of coanalytic sets.

This proves consistency of TBE-OP-1830 by failure of its antecedent.
The implication itself is a ZFC theorem of Judah and Shelah, which is not proved here.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

open Set Topology TopologicalSpace MeasureTheory
open TopologyByExample.Forcing TopologyByExample.DescriptiveSetTheory

namespace TopologyByExample.OpenProblems.Resolved.ProfileRamsey

open PorterWoodsMonkSetTheory ProfileSlalom

noncomputable section

private def support (x : Bits) := {i | x i = true}
private abbrev Inf := {x : Bits // (support x).Infinite}

private theorem fresh {U : Set ℕ} (hu : U.Infinite) {D : Set Bits} (hd : D.Countable) :
    ∃ q : Bits, (support q).Infinite ∧ support q ⊆ U ∧ q ∉ D := by
  classical
  let f := fun n ↦ (hu.natEmbedding U n).val
  have hf : Function.Injective f := Subtype.val_injective.comp (hu.natEmbedding U).injective
  obtain ⟨r, hr⟩ := (hd.insert (bits ∅)).exists_surjective (insert_nonempty _ _)
  let E := range (fun i ↦ f (2 * i + 1))
  let A := {j | ∃ n, j = f (2 * n) ∧ (r n).val j = false}
  let q := bits (E ∪ A)
  have he : support q = E ∪ A := by ext; simp [q, support, bits]
  refine ⟨q, ?_, ?_, ?_⟩
  · rw [he]
    exact (infinite_range_of_injective (show Function.Injective (fun i ↦ f (2 * i + 1)) from
      fun i j e ↦ by have := hf e; omega)).mono subset_union_left
  · rw [he]
    rintro _ (⟨i, rfl⟩ | ⟨i, rfl, _⟩)
    · exact (hu.natEmbedding U _).property
    exact (hu.natEmbedding U _).property
  intro hq
  obtain ⟨n, hn⟩ := hr ⟨q, Or.inr hq⟩
  have hff : q (f (2 * n)) ≠ true := by
    intro h
    have hm : f (2 * n) ∈ support q := h
    rw [he] at hm
    rcases hm with ⟨i, hi⟩ | ⟨i, hi, hh⟩
    · have := hf hi
      omega
    obtain rfl : i = n := by have := hf hi; omega
    rw [hn] at hh
    exact Bool.false_ne_true (hh.symm.trans h)
  apply hff
  change f (2 * n) ∈ support q
  rw [he]
  exact Or.inr ⟨n, rfl, by rw [hn]; exact Bool.eq_false_iff.mpr hff⟩

private def part (j : ℕ) (x : Bits) : Bits := fun n ↦ x (5 * n + j)
private def flag (x : Bits) := x 3 = true

private abbrev History := ℕ → Bool × Bits

private def old (B : History) (q : Bits) :=
  ∀ n, (B n).1 = true → q ≠ part 0 (B n).2 ∧ q ≠ part 1 (B n).2 ∧ q ≠ part 2 (B n).2

private def New (B : History) (p q : Bits) :=
  (support q).Infinite ∧ ((support p).Infinite → support q ⊆ support p) ∧ q ≠ p ∧ old B q

private def Step (B : History) (p x : Bits) :=
  part 0 x = p ∧ New B p (part 1 x) ∧ New B p (part 2 x) ∧ part 1 x ≠ part 2 x ∧
    (flag x ↔ ∀ n, (B n).1 = true → p ≠ part 1 (B n).2)

private theorem two (B : History) (p : Bits) :
    ∃ q r, New B p q ∧ New B p r ∧ q ≠ r := by
  classical
  let D := insert p (range (fun i ↦ part 0 (B i).2) ∪ range (fun i ↦ part 1 (B i).2) ∪
    range (fun i ↦ part 2 (B i).2))
  have hd : D.Countable :=
    (((countable_range _).union (countable_range _)).union (countable_range _)).insert p
  let U := if (support p).Infinite then support p else univ
  have hu : U.Infinite := by unfold U; split <;> first | assumption | exact infinite_univ
  have hnew (x : Bits) (hx : (support x).Infinite) (hs : support x ⊆ U) (hn : x ∉ D) :
      New B p x := by
    refine ⟨hx, fun hi ↦ by simpa only [U, ite_eq_left hi] using hs, fun h ↦ hn (Or.inl h), ?_⟩
    intro i _
    exact ⟨fun e ↦ hn (Or.inr (Or.inl (Or.inl ⟨i, e.symm⟩))),
      fun e ↦ hn (Or.inr (Or.inl (Or.inr ⟨i, e.symm⟩))),
      fun e ↦ hn (Or.inr (Or.inr ⟨i, e.symm⟩))⟩
  obtain ⟨q, hq, hs, hn⟩ := fresh hu hd
  obtain ⟨r, hr, ht, hm⟩ := fresh hu (hd.insert q)
  exact ⟨q, r, hnew q hq hs hn, hnew r hr ht (fun h ↦ hm (Or.inr h)),
    fun e ↦ hm (Or.inl e.symm)⟩

private theorem possible (B : History) (p w : Bits) :
    ∃ x : Bits, Step B p x ∧ ∃ k m : ℕ, 0 < k ∧ ∀ n : ℕ, x (k * n + m) = w n := by
  classical
  obtain ⟨q, r, hq, hr, hn⟩ := two B p
  let c := decide (∀ n, (B n).1 = true → p ≠ part 1 (B n).2)
  let x (n : ℕ) :=
    if n % 5 = 0 then p (n / 5)
    else if n % 5 = 1 then q (n / 5)
    else if n % 5 = 2 then r (n / 5)
    else if n % 5 = 3 then c else w (n / 5)
  have h0 : part 0 x = p := by ext i; simp [part, x, show (5 * i) / 5 = i by omega]
  have h1 : part 1 x = q := by
    ext i
    simp [part, x, show (5 * i + 1) / 5 = i by omega, show (5 * i + 1) % 5 = 1 by omega]
  have h2 : part 2 x = r := by
    ext i
    simp [part, x, show (5 * i + 2) / 5 = i by omega, show (5 * i + 2) % 5 = 2 by omega]
  refine ⟨x, ?_, 5, 4, by decide, fun i ↦ ?_⟩
  · rw [Step, h0, h1, h2]
    exact ⟨rfl, hq, hr, hn, by change c = true ↔ _; simp [c]⟩
  simp [x, show (5 * i + 4) / 5 = i by omega, show (5 * i + 4) % 5 = 4 by omega]

private theorem big (p : Bits) : (support p).Infinite ↔ ∀ n, ∃ i > n, p i = true := by
  simp only [support, Set.infinite_iff_exists_gt, mem_ofPred_eq]
  exact forall_congr' fun _ ↦ exists_congr fun _ ↦ and_comm

private theorem big_gdelta : IsGδ {p : Bits | (support p).Infinite} := by
  have h : {p : Bits | (support p).Infinite} = ⋂ n, ⋃ i > n, {p : Bits | p i = true} := by
    ext p
    simp [big]
  rw [h]
  exact IsGδ.iInter fun _ ↦ (isOpen_iUnion fun i ↦ isOpen_iUnion fun _ ↦
    (isOpen_discrete {true}).preimage (continuous_apply i)).isGδ

private abbrev Triple := History × Bits × Bits

private theorem cont (j : ℕ) : Continuous (part j) :=
  continuous_pi fun i ↦ continuous_apply (5 * i + j)

private theorem bStep : @MeasurableSet Triple (borel Triple)
    {x : Triple | Step x.1 x.2.1 x.2.2} := by
  let : MeasurableSpace Triple := borel _
  let : BorelSpace Triple := ⟨rfl⟩
  let P := fun x : Triple ↦ x.2.1
  let F := fun j (x : Triple) ↦ part j x.2.2
  let G := fun n j (x : Triple) ↦ part j (x.1 n).2
  have hp : Continuous P := continuous_snd.fst
  have hf (j) : Continuous (F j) := (cont j).comp continuous_snd.snd
  have hg (n j) : Continuous (G n j) :=
    (cont j).comp (((continuous_apply n).comp continuous_fst).snd)
  have hv (n) : BPred (fun x : Triple ↦ (x.1 n).1 = true) :=
    bDiscrete (((continuous_apply n).comp continuous_fst).fst) (· = true)
  have hne {f g : Triple → Bits} (h : Continuous f) (k : Continuous g) :
      BPred (fun x ↦ f x ≠ g x) := (isClosed_eq h k).measurableSet.compl
  have hnew (j : ℕ) : BPred (fun x ↦ New x.1 (P x) (F j x)) := by
    unfold New
    refine bAnd ((big_gdelta.preimage (hf j)).measurableSet) ?_
    refine bAnd (bImp (big_gdelta.preimage hp).measurableSet ?_) ?_
    · refine bAll fun i ↦ bImp ?_ ?_
      · exact bDiscrete ((continuous_apply i).comp (hf j)) (· = true)
      exact bDiscrete ((continuous_apply i).comp hp) (· = true)
    refine bAnd (hne (hf j) hp) ?_
    unfold old
    exact bAll fun n ↦ bImp (hv n) (bAnd (hne (hf j) (hg n 0))
      (bAnd (hne (hf j) (hg n 1)) (hne (hf j) (hg n 2))))
  have hflag : BPred (fun x : Triple ↦ flag x.2.2) :=
    bDiscrete (f := fun x : Triple ↦ x.2.2 3) (by fun_prop) (· = true)
  have hcond := bAll fun n ↦ bImp (hv n) (hne hp (hg n 1))
  change BPred (fun x : Triple ↦ Step x.1 x.2.1 x.2.2)
  simp only [Step, iff_iff_implies_and_implies]
  exact bAnd (isClosed_eq (hf 0) hp).measurableSet
    (bAnd (hnew 1) (bAnd (hnew 2) (bAnd (hne (hf 1) (hf 2))
      (bAnd (bImp hflag hcond) (bImp hcond hflag)))))

private def Sigma (Z : Set Inf) : Prop :=
  ∃ C : Set (Inf × (ℕ → ℕ)), IsCoanalyticSet C ∧ Z = Prod.fst '' C

private theorem sigma_part {S : Set Bits} (hs : AnalyticSet Sᶜ) (j : ℕ)
    {P : Set Bits} (hp : IsClosed P) :
    Sigma {x : Inf | ∃ b ∈ S, b ∈ P ∧ x.val = part j b} := by
  let : PolishSpace Bits := ⟨⟩
  let : PolishSpace Inf := big_gdelta.polishSpace
  let : PolishSpace (Inf × (ℕ → ℕ)) := ⟨⟩
  let : MeasurableSpace (Inf × (ℕ → ℕ)) := borel _
  let : BorelSpace (Inf × (ℕ → ℕ)) := ⟨rfl⟩
  obtain ⟨u, hu, hu'⟩ := PolishSpace.exists_nat_nat_continuous_surjective Bits
  let g (z : Inf × (ℕ → ℕ)) := u z.2
  have hg : Continuous g := hu.comp continuous_snd
  let D := {z : Inf × (ℕ → ℕ) | g z ∈ P ∧ z.1.val = part j (g z)}
  have hd : IsClosed D :=
    (hp.preimage hg).inter (isClosed_eq (continuous_subtypeVal.comp continuous_fst)
      ((cont j).comp hg))
  refine ⟨g ⁻¹' S ∩ D, ?_, ?_⟩
  · have he : (g ⁻¹' S ∩ D)ᶜ = ⋃ i : Bool, if i then g ⁻¹' Sᶜ else Dᶜ := by
      ext
      simp [or_comm]
    have ha : AnalyticSet ((g ⁻¹' S ∩ D)ᶜ) := by
      rw [he]
      apply AnalyticSet.iUnion
      rintro (_ | _)
      · exact hd.measurableSet.compl.analyticSet
      exact hs.preimage hg
    obtain ⟨Y, t, hY, v, hv, hr⟩ := analyticSet_iff_exists_polishSpace_range.mp ha
    cases isEmpty_or_nonempty Y with
    | inl hi => exact Or.inl (hr.symm.trans (range_eq_empty _))
    | inr hn =>
      obtain ⟨w, hw, hw'⟩ := PolishSpace.exists_nat_nat_continuous_surjective Y
      exact Or.inr ⟨v ∘ w, hv.comp hw, (hw'.range_comp v).trans hr⟩
  ext x
  constructor
  · rintro ⟨b, hB, hP, h⟩
    obtain ⟨r, hr⟩ := hu' b
    exact ⟨(x, r), ⟨by simpa only [mem_preimage, g, hr] using hB,
      by simpa only [D, g, hr, mem_ofPred_eq] using And.intro hP h⟩, rfl⟩
  rintro ⟨z, ⟨hm, hp', h⟩, rfl⟩
  exact ⟨_, hm, hp', h⟩

private theorem witness (h : VidnyanszkyCoanalyticInduction) :
    ∃ Z : Set Inf, Sigma Z ∧ Sigma Zᶜ ∧ ∀ U : Set ℕ, U.Infinite →
      (∃ x ∈ Z, support x.val ⊆ U) ∧ (∃ x ∉ Z, support x.val ⊆ U) := by
  have hu : ¬Countable Bits := by
    intro hc
    obtain ⟨f, hf⟩ := exists_surjective_nat Bits
    obtain ⟨n, hn⟩ := hf fun i ↦ !f i i
    have he := congrFun hn n
    cases hx : f n n <;> simp [hx] at he
  let : PolishSpace Bits := ⟨⟩
  let : MeasurableSpace Triple := borel _
  let : BorelSpace Triple := ⟨rfl⟩
  obtain ⟨S, ι, t, p, a, hs, hp, rfl, hstep⟩ := h Bits hu _ bStep.compl.analyticSet possible
  choose B hb hb' ht using hstep
  have step (i) : Step (B i) (p i) (a i) := ht i
  have prev (i j : ι) (hij : i < j) (q) (hq : old (B j) q) :
      q ≠ p i ∧ q ≠ part 1 (a i) ∧ q ≠ part 2 (a i) := by
    obtain ⟨n, hn⟩ := hb j i hij
    have h := hq n
    rw [hn] at h
    rw [← (step i).1]
    exact h rfl
  have diff (i j) : part 1 (a i) ≠ part 2 (a j) := by
    rcases lt_trichotomy i j with h | rfl | h
    · exact (prev i j h _ (step j).2.2.1.2.2.2).2.1.symm
    · exact (step i).2.2.2.1
    exact (prev j i h _ (step i).2.1.2.2.2).2.2
  let Z := {x : Inf | ∃ i, x.val = part 1 (a i)}
  have neg (i) : flag (a i) ↔ ∀ j, p i ≠ part 1 (a j) := by
    rw [(step i).2.2.2.2]
    constructor
    · intro he j
      rcases lt_trichotomy i j with h | rfl | h
      · exact (prev i j h _ (step j).2.1.2.2.2).1.symm
      · exact (step i).2.1.2.2.1.symm
      obtain ⟨n, hn⟩ := hb i j h
      have h := he n
      rw [hn] at h
      exact h rfl
    intro hn n he
    obtain ⟨j, _, h⟩ := hb' i n (B i n).2 (by exact Prod.ext he rfl)
    rw [← h]
    exact hn j
  refine ⟨Z, ?_, ?_, ?_⟩
  · simpa [Z, mem_range] using
      sigma_part hs 1 (isClosed_univ (X := Bits))
  · have hf : IsClosed {b | flag b} := isClosed_singleton.preimage (continuous_apply 3)
    have he : Zᶜ = {x : Inf | ∃ b ∈ range a, b ∈ {y | flag y} ∧ x.val = part 0 b} := by
      ext x
      constructor
      · intro hx
        obtain ⟨i, hi⟩ := hp x.val
        exact ⟨a i, mem_range_self _, (neg i).mpr (fun j h ↦ hx ⟨j, hi.symm.trans h⟩),
          hi.symm.trans (step i).1.symm⟩
      rintro ⟨_, ⟨i, rfl⟩, hf, hx⟩ ⟨j, he⟩
      exact (neg i).mp hf j ((step i).1.symm.trans (hx.symm.trans he))
    rw [he]
    exact sigma_part hs 0 hf
  intro U hu
  obtain ⟨i, hi⟩ := hp (bits U)
  have he : support (p i) = U := by rw [hi]; ext; simp [support, bits]
  have hU : (support (p i)).Infinite := he.symm ▸ hu
  rw [← he]
  obtain ⟨_, hq, hr, _⟩ := step i
  refine ⟨⟨⟨_, hq.1⟩, ⟨i, rfl⟩, hq.2.1 hU⟩, ⟨⟨_, hr.1⟩, ?_, hr.2.1 hU⟩⟩
  rintro ⟨j, hj⟩
  exact diff j i hj.symm

/-- Constructibility gives a non-Ramsey Δ¹₂ set, refuting the common premise. -/
public theorem op1830 (hL : Satisfies (Set.univ : Set ZFSet.{0}) axL.{0}) :
    DeltaOneTwoRamseyImpliesSigmaOneTwoRamsey := by
  intro h
  obtain ⟨Z, hz, hn, hw⟩ := witness (vidnyanszkyCoanalyticInduction_of_satisfies_axL hL)
  obtain ⟨B, _, hb, hhom⟩ := h Z hz hn ∅ univ infinite_univ
  obtain ⟨⟨x, hx, hs⟩, ⟨y, hy, ht⟩⟩ := hw B hb
  exfalso
  rcases hhom with h | h
  · exact hy (h y ⟨by simp,
      by simpa only [Finset.coe_empty, empty_union, support] using ht, by simp⟩)
  exact h x ⟨by simp, by simpa only [Finset.coe_empty, empty_union, support] using hs, by simp⟩ hx

assert_standard_axioms op1830

end

end TopologyByExample.OpenProblems.Resolved.ProfileRamsey
