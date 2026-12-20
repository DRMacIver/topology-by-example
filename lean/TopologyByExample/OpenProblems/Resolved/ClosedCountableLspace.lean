/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.PearlTopologyProceedings2
import all TopologyByExample.Theorems.CompactHausdorffDyadicTheorems
import TopologyByExample.Spaces.MooreLSpace.HereditarilyLindelof
import TopologyByExample.Spaces.TodorcevicStrongS

/-!
# An L-space with closed countable subsets under CH

Build a Boolean matrix with rows indexed by ω₁ and columns by pairs of countable ordinals.
Row α has a free part on columns with first index below α. Baire category lets the free
part meet one member of each of countably many sequences of disjoint finite patterns.
By CH every such sequence is met by all sufficiently late rows. The Δ-system lemma then
excludes uncountable right-separated sequences.

On the remaining columns prescribe the Kronecker delta of the row index and second
column index. A single sufficiently late column separates any point from a given countable
set of other points.

This file was written by Codex (OpenAI's GPT-6.3 Astra model) working under the direction
of Deklan Webster.
-/

open Set Cardinal Topology TopologicalSpace

namespace TopologyByExample.OpenProblems.Resolved.ClosedCountableLspace

private abbrev Ω := OmegaOne
private abbrev I := Ω × Ω
private abbrev Code := ℕ → Finset I × Finset I
private abbrev Req := {p : Code // Pairwise fun n m => Disjoint (p n).1 (p m).1}

private def accepts (p : Req) : Set (I → Bool) :=
  ⋃ n : ℕ, {f | ∀ i ∈ (p.val n).1, f i = decide (i ∈ (p.val n).2)}

private theorem accepts_open (p : Req) : IsOpen (accepts p) := by
  apply isOpen_iUnion
  intro n
  simp only [ofPred_forall]
  exact isOpen_biInter_finset fun i _ =>
    (isOpen_discrete ({decide (i ∈ (p.val n).2)} : Set Bool)).preimage
      (show Continuous (fun f : I → Bool => f i) from continuous_apply i)

private theorem accepts_dense (p : Req) : Dense (accepts p) := by
  rw [dense_iff_inter_open]
  rintro U ho ⟨f, hf⟩
  obtain ⟨F, W, hw, hs⟩ := isOpen_pi_iff.mp ho _ hf
  have hex : ∃ n, Disjoint F (p.val n).1 := by
    by_contra! h
    choose x hx hy using fun n => Finset.not_disjoint_iff.mp (h n)
    have he : Function.Injective (fun n => (⟨x n, hx n⟩ : F)) := by
      intro n m he
      have hx' : x n = x m := congrArg Subtype.val he
      exact of_not_not fun hne =>
        Finset.disjoint_left.mp (p.prop hne) (hy n) (hx'.symm ▸ hy m)
    exact (Finite.of_injective _ he).false
  obtain ⟨n, hn⟩ := hex
  let g (i : I) := if i ∈ F then f i else decide (i ∈ (p.val n).2)
  refine ⟨g, hs fun i hi => ?_, mem_iUnion.mpr ⟨n, fun i hi => ?_⟩⟩
  · rw [show g i = f i from ite_eq_left hi]
    exact (hw i hi).2
  · exact ite_eq_right (fun h => Finset.disjoint_left.mp hn h hi)

private theorem matrix (ch : (𝔠 : Cardinal.{0}) = ℵ₁) :
    ∃ f : Ω → I → Bool,
      (∀ a b c, a ≤ b → f a (b, c) = decide (a = c)) ∧
      ∀ p : Req, ∃ b, ∀ a, b < a → f a ∈ accepts p := by
  have ho : #Ω = 𝔠 := TodorcevicStrongSSpace.cardinality.trans ch.symm
  have hcode : #Code = #Ω := by
    simp only [Code, I, mk_arrow, lift_id, mk_prod, mk_finset_of_infinite,
      mk_nat, ho, mul_eq_self aleph0_le_continuum, continuum_power_aleph0]
  obtain ⟨e⟩ := Cardinal.eq.mp hcode
  let J (a : Ω) := {p : Req | e p.val < a}
  have hc (a : Ω) : Countable (J a) := by
    have : Countable (Iio a) := (OmegaOne.countable_Iio a).to_subtype
    exact Function.Injective.countable (f := fun p : J a => (⟨e p.val.val, p.prop⟩ : Iio a))
      fun _ _ h => Subtype.ext (Subtype.ext (e.injective (congrArg Subtype.val h)))
  choose g hg using fun a => (dense_iInter_of_isOpen
    (fun p : J a => accepts_open p.val) (fun p => accepts_dense p.val)).nonempty
  refine ⟨fun a i => if i.1 < a then g a i else decide (a = i.2),
    fun a b c hab => ite_eq_right (not_lt.mpr hab), fun p => ?_⟩
  have ht := countable_iUnion fun n => ((p.val n).1.finite_toSet.image Prod.fst).countable
  obtain ⟨b, hb⟩ := OmegaOne.bddAbove_of_countable ht
  refine ⟨max b (e p.val), fun a ha => ?_⟩
  have hm : g a ∈ accepts p := mem_iInter.mp (hg a) ⟨p, (max_lt_iff.mp ha).2⟩
  obtain ⟨n, hn⟩ := mem_iUnion.mp hm
  refine mem_iUnion.mpr ⟨n, fun i hi => ?_⟩
  have h : i.1 ≤ b := hb (mem_iUnion.mpr ⟨n, i, hi, rfl⟩)
  exact (ite_eq_left (h.trans_lt (max_lt_iff.mp ha).1)).trans (hn i hi)

open Solutions.MooreLSpace

private theorem hl {f : Ω → I → Bool}
    (hf : ∀ p : Req, ∃ b, ∀ a, b < a → f a ∈ accepts p) :
    HereditarilyLindelofSpace (range f) := by
  classical
  by_contra hn
  obtain ⟨x, U, ho, hx, hs⟩ := exists_rightSeparated_of_not_hereditarilyLindelofSpace' hn
  have hinj := injective_of_rightSeparated hx hs
  choose a ha using fun b => (x b).prop
  have hai : Function.Injective a := by
    intro b c he
    apply hinj
    exact Subtype.ext ((ha b).symm.trans ((congrArg f he).trans (ha c)))
  have cells (b : Ω) : ∃ F : Finset I, ∀ y : range f,
      (∀ i ∈ F, y.val i = (x b).val i) → y ∈ U b := by
    obtain ⟨V, hv, he⟩ := isOpen_induced_iff.mp (ho b)
    have hm := hx b
    rw [← he] at hm ⊢
    obtain ⟨F, W, hw, h⟩ := isOpen_pi_iff.mp hv _ hm
    exact ⟨F, fun y hy => h fun i hi => (hy i hi).symm ▸ (hw i hi).2⟩
  choose F hF using cells
  obtain ⟨A, R, _, hA, hr⟩ := CompactHausdorff.delta_system_uncountable
    univ (not_countable_univ (α := Ω)) F
  have hex : ∃ v : R → Bool, ¬ {b ∈ A | ∀ i : R, (x b).val i = v i}.Countable := by
    by_contra! h
    apply hA
    have hc : (⋃ v : R → Bool, {b ∈ A | ∀ i : R, (x b).val i = v i}).Countable :=
      countable_iUnion h
    refine hc.mono ?_
    intro b hb
    apply mem_iUnion.mpr
    refine ⟨fun i => (x b).val i, ?_⟩
    exact ⟨hb, fun _ => rfl⟩
  obtain ⟨v, hv⟩ := hex
  let B := {b ∈ A | ∀ i : R, (x b).val i = v i}
  have : Infinite B := by
    by_contra! h
    exact hv (toFinite B).countable
  let d := Infinite.natEmbedding B
  let k (n : ℕ) := (d n).val
  let p : Code := fun n => (F (k n) \ R, (F (k n)).filter fun i => (x (k n)).val i)
  have hp : Pairwise fun n m => Disjoint (p n).1 (p m).1 := by
    intro n m hne
    have hkm : k n ≠ k m := fun h => hne (d.injective (Subtype.ext h))
    apply Finset.disjoint_left.mpr
    intro i hi hj
    have hu := Finset.mem_inter.mpr ⟨(Finset.mem_sdiff.mp hi).1, (Finset.mem_sdiff.mp hj).1⟩
    exact (Finset.mem_sdiff.mp hi).2 (hr _ (d n).prop.1 _ (d m).prop.1 hkm ▸ hu)
  obtain ⟨b, hb⟩ := hf ⟨p, hp⟩
  obtain ⟨c, hc⟩ := OmegaOne.bddAbove_of_countable (countable_range k)
  have hsmall := (OmegaOne.countable_Iic c).union ((OmegaOne.countable_Iic b).preimage hai)
  obtain ⟨j, hj, hje⟩ := not_subset.mp (show ¬ B ⊆ Iic c ∪ a ⁻¹' Iic b from
    fun h => hv (hsmall.mono h))
  have hjc : c < j := lt_of_not_ge fun h => hje (Or.inl h)
  have hjb : b < a j := lt_of_not_ge fun h => hje (Or.inr h)
  obtain ⟨n, hn⟩ := mem_iUnion.mp (hb _ hjb)
  apply hs (k n) j ((hc (mem_range_self n)).trans_lt hjc)
  apply hF
  intro i hi
  by_cases hir : i ∈ R
  · exact (hj.2 ⟨i, hir⟩).trans (((d n).prop.2 ⟨i, hir⟩).symm)
  · have hh : f (a j) i = decide (i ∈ (p n).2) := hn i (Finset.mem_sdiff.mpr ⟨hi, hir⟩)
    rw [← ha, hh]
    simp [p, hi]

/-- TBE-OP-2585. CH supplies a regular L-space with every countable subset closed. -/
public theorem op2585 (ch : (𝔠 : Cardinal.{0}) = ℵ₁) :
    PearlTopologyProceedings2.NyikosSurveyALSpaceCountableSubsetsClosedZfc := by
  obtain ⟨f, h, hf⟩ := matrix ch
  have hinj : Function.Injective f := by
    intro a b he
    have hv := h a (max a b) a (le_max_left _ _)
    rw [he, h _ _ _ (le_max_right _ _)] at hv
    exact (of_decide_eq_true (hv.trans (decide_eq_true rfl))).symm
  let r : range f → Ω := fun x => x.prop.choose
  have hr (x : range f) : f (r x) = x.val := x.prop.choose_spec
  have closed (C : Set (range f)) (hc : C.Countable) : IsClosed C := by
    rw [← isOpen_compl_iff, isOpen_iff_forall_mem_open]
    intro x hx
    obtain ⟨b, hb⟩ := OmegaOne.bddAbove_of_countable (hc.image r)
    let i : I := (max b (r x), r x)
    refine ⟨{y | y.val i = true}, ?_, (isOpen_discrete ({true} : Set Bool)).preimage
      (show Continuous (fun y : range f => y.val i) from
        (continuous_apply i).comp continuous_subtypeVal), ?_⟩
    · intro y hy hyC
      change y.val i = true at hy
      rw [← hr y, show i = (max b (r x), r x) from rfl,
        h (r y) _ _ ((hb (mem_image_of_mem _ hyC)).trans (le_max_left _ _))] at hy
      have he : r y = r x := of_decide_eq_true hy
      exact hx ((show y = x from Subtype.ext ((hr y).symm.trans
        ((congrArg f he).trans (hr x)))) ▸ hyC)
    · change x.val i = true
      rw [← hr x]
      exact (h _ _ _ (le_max_right _ _)).trans (decide_eq_true rfl)
  refine ⟨range f, inferInstance, inferInstance, inferInstance, hl hf, ?_, closed⟩
  intro hs
  obtain ⟨D, hd, hdense⟩ := exists_countable_dense (range f)
  have he : D = Set.univ := (closed D hd).closure_eq.symm.trans hdense.closure_eq
  have ht : Countable (range f) := countable_univ_iff.mp (he ▸ hd)
  exact not_countable (α := Ω) (Function.Injective.countable
    (f := rangeFactorization f) fun _ _ h' => hinj (congrArg Subtype.val h'))

end TopologyByExample.OpenProblems.Resolved.ClosedCountableLspace
