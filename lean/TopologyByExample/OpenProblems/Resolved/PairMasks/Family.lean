/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.OpenProblems.Resolved.PairMasks.Choose
public import TopologyByExample.OpenProblems.Resolved.RowFormsGraph
import all TopologyByExample.OpenProblems.Resolved.RowFormsGraph

/-!
# A Fréchet graph with paired detection

At each countable stage, project to the compact metrizable group given by
earlier characters. Select sequences with limit zero whenever possible.
Under CH all countable arrays and all sets of positions can be scheduled.
Protecting the selected limits, including against characters added at the
current stage, ensures the Fréchet property.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/


@[expose] public noncomputable section

open Set Filter Topology Function
open Cardinal hiding univ

namespace TopologyByExample.OpenProblems.Resolved.PairMasks

open RowForms Masks SequentialMasks

/-- Paired character support. -/
def both (χ : Character) := {i | i ∈ hits χ ∨ mate i ∈ hits χ}

/-- A character family making a countably compact Fréchet graph while
detecting at least one member of every unbounded sequence of pairs
infinitely often. -/
structure Witness (χ : Family) : Prop where
  rows : ∀ i r, ∀ᶠ k in atTop, χ i (unit r k) = 0
  detects : ∀ S : Set I, (∀ i, (S ∩ both (χ i)).Finite) → BddAbove (Prod.fst '' S)
  captures : Captures χ

private theorem bounded {C : Set Character} {S : Set I} (hs : (paired C).small S)
    (h : ∀ χ ∈ C, (S ∩ both χ).Finite) : BddAbove (Prod.fst '' S) := by
  obtain ⟨T,⟨p,D,hd,hdc,hp⟩,ht⟩ := hs
  obtain ⟨q, hq⟩ := ((hd.biUnion fun χ hχ ↦ h χ (hdc hχ)).image Prod.fst).bddAbove
  refine ⟨max p q, ?_⟩
  rintro _ ⟨i, hi, rfl⟩
  rcases ht i hi with h | h
  · rcases hp _ h with h | ⟨χ,hχ,hx⟩
    · exact h.le.trans (le_max_left _ _)
    exact (hq ⟨i,mem_iUnion₂.mpr ⟨χ,hχ,hi,.inl hx⟩,rfl⟩).trans (le_max_right _ _)
  rcases hp _ h with h | ⟨χ,hχ,hx⟩
  · exact h.le.trans (le_max_left _ _)
  exact (hq ⟨i,mem_iUnion₂.mpr ⟨χ,hχ,hi,.inr hx⟩,rfl⟩).trans (le_max_right _ _)

private abbrev Index := OmegaOne ≃ OmegaOne × ℕ

private abbrev before (e : Index) (α : OmegaOne) := {i | (e i).1 < α}

private theorem countable_before (e : Index) (α : OmegaOne) : (before e α).Countable := by
  apply (((OmegaOne.countable_Iio α).prod (countable_univ (α := ℕ))).image e.symm).mono
  exact fun i hi ↦ ⟨e i, ⟨hi,mem_univ _⟩, e.symm_apply_apply _⟩

private abbrev Base (e : Index) (α : OmegaOne) := K × (before e α → F)

private abbrev Node := (ℕ → Character) × (ℕ → K)

private def oldRows {α : OmegaOne} (s : Iio α → Node) := ⋃ i, range (s i).1

private def oldSeq {α : OmegaOne} (s : Iio α → Node) := range (fun i ↦ (s i).2)

private def view (e : Index) {α : OmegaOne} (s : Iio α → Node) (v : P) : Base e α :=
  (v.1, fun i ↦ (s ⟨(e i).1, i.property⟩).1 (e i).2 v.1 + v.2 i)

private def Accept (e : Index) {α : OmegaOne} (s : Iio α → Node) (a : Matrix) (w : ℕ → K) :=
  ∃ (t : ℕ → I) (v : Base e α), Tendsto (Prod.fst ∘ t) atTop atTop ∧
    Tendsto (fun n ↦ view e s (a (t n))) atTop (𝓝 v) ∧
    ((∀ n : ℕ, (0 : Base e α) ∈ closure (range fun m ↦ view e s (a (n,m)))) → v = 0) ∧
    ∀ n, w n = (a (t n)).1 - v.1

private structure Stage (e : Index) (a : Matrix) (S : Set I) {α : OmegaOne}
    (s : Iio α → Node) (q : Node) : Prop where
  selected : Accept e s a q.2
  null : Tendsto q.2 atTop (𝓝 0)
  compatible : ∀ n, admits (insert q.2 (oldSeq s)) (q.1 n)
  suitable : Suitable (paired (oldRows s ∪ range q.1)) (insert q.2 (oldSeq s))
  detects : (∀ χ ∈ oldRows s ∪ range q.1, (S ∩ both χ).Finite) → BddAbove (Prod.fst '' S)

private theorem step (e : Index) {α : OmegaOne} (s : Iio α → Node)
    (ha : Suitable (paired (oldRows s)) (oldSeq s))
    (hz : ∀ w ∈ oldSeq s, Tendsto w atTop (𝓝 0)) (a : Matrix) (S : Set I) :
    ∃ q, Stage e a S s q := by
  classical
  have : Countable (Iio α) := (OmegaOne.countable_Iio α).to_subtype
  have : Countable (before e α) := (countable_before e α).to_subtype
  have hc : (oldSeq s).Countable := countable_range _
  obtain ⟨t,v,ht,hv,h0⟩ := RowForms.small_selection (view e s ∘ a)
  let z (n : ℕ) := (a (t n)).1 - v.1
  have hu : Tendsto z atTop (𝓝 0) := by
    simpa only [z, view, comp_apply, sub_self] using hv.fst_nhds.sub_const v.1
  obtain ⟨D,g,hd,had,hg,hs⟩ := PairMasks.thin ha hc hz z hu
  have hn : ∀ w ∈ insert (z ∘ g) (oldSeq s), Tendsto w atTop (𝓝 0) :=
    forall_mem_insert.mpr ⟨hu.comp hg,hz⟩
  obtain ⟨χ, hχ, hr, hdet⟩ := detect hs (hc.insert _) hn S
  obtain ⟨f, he⟩ := (hd.insert χ).exists_eq_range (insert_nonempty _ _)
  have hsub : D ⊆ range f := he ▸ subset_insert χ D
  refine ⟨(f,z ∘ g), ⟨t ∘ g,v,ht.comp hg,hv.comp hg,h0,fun _ ↦ rfl⟩, hu.comp hg, ?_,
    lift_suitable (union_subset_union_right _ hsub) hs, ?_⟩
  · intro n
    have hf : f n ∈ insert χ D := by rw [he]; exact mem_range_self _
    rcases hf with h | h
    · change admits _ (f n)
      rw [show f n = χ from h]
      exact ⟨hχ,hr⟩
    exact had _ h
  intro h
  have hx : χ ∈ range f := by rw [← he]; exact mem_insert _ _
  have hξ := (h χ (.inr hx)).subset (show {i ∈ S | χ (unit i.1 i.2) ≠ 0} ⊆ S ∩ both χ from
    fun _ hi ↦ ⟨hi.1,.inl hi.2⟩)
  exact bounded (hdet hξ) fun ξ hξ ↦ h ξ ((union_subset_union_right _ hsub) hξ)

private theorem recurse (e : Index) (a : OmegaOne → Matrix) (S : OmegaOne → Set I) :
    ∃ p : OmegaOne → Node, ∀ α, Stage e (a α) (S α) (α := α) (fun i ↦ p i.val) (p α) := by
  classical
  let Valid {α : OmegaOne} (s : Iio α → Node) :=
    Suitable (paired (oldRows s)) (oldSeq s) ∧ ∀ w ∈ oldSeq s, Tendsto w atTop (𝓝 0)
  have ex (α : OmegaOne) (s : Iio α → Node) :
      ∃ q, Valid s → Stage e (a α) (S α) s q := by
    by_cases h : Valid s
    · obtain ⟨q, hq⟩ := step e s h.1 h.2 (a α) (S α)
      exact ⟨q, fun _ ↦ hq⟩
    exact ⟨0, fun hv ↦ (h hv).elim⟩
  obtain ⟨p,hp⟩ := select (E := Node) (fun α s q ↦ Valid s → Stage e (a α) (S α) s q) ex
  refine ⟨p, fun α ↦ ?_⟩
  induction α using WellFoundedLT.induction with
  | ind α ih =>
    let t (β : OmegaOne) (i : Iio β) := p i.val
    refine hp α ⟨?_, ?_⟩
    · intro B hb hf
      by_cases h : B.Nonempty
      swap
      · exact suitable_empty _ B (fun x hx ↦ (h ⟨x, hx⟩).elim) hf
      choose i hi using fun w : B ↦ hb w.property
      have : Finite B := hf.to_subtype
      let _ := Fintype.ofFinite B
      obtain ⟨u, hu⟩ := h
      obtain ⟨w, _, hm⟩ := Finset.univ.exists_max_image i ⟨⟨u,hu⟩, Finset.mem_univ _⟩
      have hsub : oldRows (t (i w)) ∪ range (p (i w)).1 ⊆ oldRows (t α) := by
        rintro χ (hc | hc)
        · obtain ⟨j,hj⟩ := mem_iUnion.mp hc
          exact mem_iUnion.mpr ⟨⟨j.val,
            lt_trans (show j.val < (i w).val from j.property) (i w).property⟩,hj⟩
        exact mem_iUnion.mpr ⟨i w,hc⟩
      refine lift_suitable hsub (ih (i w) (i w).property).suitable B ?_ hf
      intro x hx
      let v : B := ⟨x,hx⟩
      rcases (hm v (Finset.mem_univ _)).eq_or_lt with he | hl
      · exact .inl ((hi v).symm.trans (congrArg (fun b ↦ (p b.val).2) he))
      exact .inr ⟨⟨(i v).val,hl⟩,hi v⟩
    · rintro _ ⟨i, rfl⟩
      exact (ih i i.property).null

private def proj (e : Index) (α : OmegaOne) (v : P) : Base e α :=
  (v.1, fun i ↦ v.2 i)

private theorem lift_selection (e : Index) (χ : Family) (a : Matrix) (α : OmegaOne)
    (h : ∀ j, ∀ i ∉ before e α, (a j).2 i = χ i (a j).1)
    {t : ℕ → I} {p : Base e α}
    (ht : Tendsto (fun n ↦ proj e α (a (t n))) atTop (𝓝 p))
    (he : ∀ i ∉ before e α, ∀ᶠ n in atTop, χ i ((a (t n)).1 - p.1) = 0) :
    ∃ y ∈ group χ, Tendsto (a ∘ t) atTop (𝓝 y) ∧ (p = 0 → y = 0) := by
  classical
  let b (i : OmegaOne) := if hi : i ∈ before e α then p.2 ⟨i,hi⟩ else χ i p.1
  refine ⟨(p.1,b), ?_, ht.fst_nhds.prodMk_nhds (tendsto_pi_nhds.mpr ?_), ?_⟩
  · apply (countable_before e α).mono
    exact fun i h ↦ by_contra fun hn ↦ h (dite_eq_right hn)
  · intro i
    by_cases hi : i ∈ before e α
    · change Tendsto (fun n ↦ (a (t n)).2 i) atTop (𝓝 (b i))
      rw [show b i = p.2 ⟨i,hi⟩ from dite_eq_left hi]
      exact tendsto_pi_nhds.mp ht.snd_nhds ⟨i,hi⟩
    refine tendsto_const_nhds.congr' ?_
    filter_upwards [he i hi] with n hn
    rw [show b i = _ from dite_eq_right hi, h _ _ hi]
    rwa [map_sub, sub_eq_zero, eq_comm] at hn
  · intro hp
    subst p
    refine Prod.ext rfl (funext fun i ↦ ?_)
    change b i = 0
    simp [b]

private theorem schedule (e : Index) (hCH : (𝔠 : Cardinal.{0}) = ℵ₁) :
    ∃ (a : OmegaOne → Matrix) (S : OmegaOne → Set I), Surjective S ∧
      ∀ u : Matrix, (∀ j, {i | (u j).2 i ≠ 0}.Countable) →
        ∃ α, a α = u ∧ ∀ j, ∀ i ∉ before e α, (u j).2 i = 0 := by
  have hΩ : #OmegaOne = 𝔠 := by simp [OmegaOne, hCH]
  have hc : #(Set I × OmegaOne) ≤ #(ℕ → ℕ) := by
    simp [I, hΩ, mk_prod, mul_eq_self aleph0_le_continuum]
  obtain ⟨i⟩ := hc
  let q : (ℕ → ℕ) → Set I × OmegaOne := invFun i
  have hq : Surjective q := invFun_surjective i.injective
  obtain ⟨a,b,hb⟩ := RowForms.book hCH
  refine ⟨a, Prod.fst ∘ q ∘ b, ?_, ?_⟩
  · intro S
    obtain ⟨f,hf⟩ := hq (S,Classical.arbitrary _)
    obtain ⟨α,-,ha,-⟩ := hb 0 (by simp) f
    exact ⟨α, by simp [ha,hf]⟩
  intro u hu
  obtain ⟨β,hβ⟩ := OmegaOne.bddAbove_of_countable
    ((countable_iUnion hu).image (Prod.fst ∘ e))
  obtain ⟨γ,hγ⟩ := OmegaOne.bddAbove_of_countable
    ((OmegaOne.countable_Iic β).image (Prod.snd ∘ q ∘ b))
  obtain ⟨δ,hδ⟩ := exists_gt γ
  obtain ⟨f,hf⟩ := hq (∅,δ)
  obtain ⟨α,ha,hbf,-⟩ := hb u hu f
  have hlt : β < α := lt_of_not_ge fun h ↦ hδ.not_ge
    (hγ ⟨α,h,by simp [hbf,hf]⟩)
  exact ⟨α,ha,fun j i hi ↦ by_contra fun h ↦
    hi ((hβ (mem_image_of_mem (Prod.fst ∘ e) (mem_iUnion.mpr ⟨j,h⟩))).trans_lt hlt)⟩

/-- CH suffices for the paired character construction. -/
theorem exists_witness (hCH : (𝔠 : Cardinal.{0}) = ℵ₁) : ∃ χ, Witness χ := by
  have hΩ : #OmegaOne = 𝔠 := by simp [OmegaOne, hCH]
  obtain ⟨e⟩ := Cardinal.eq.mp (show #OmegaOne = #(OmegaOne × ℕ) by simp [hΩ,mk_prod])
  obtain ⟨s,S,hS,hb⟩ := schedule e hCH
  obtain ⟨q,hq⟩ := recurse e s S
  let χ (i : OmegaOne) := (q (e i).1).1 (e i).2
  refine ⟨χ, fun i ↦ ((hq _).compatible _).2, ?_, ?_⟩
  · intro A hs
    obtain ⟨α,rfl⟩ := hS A
    have hm (β : OmegaOne) (n : ℕ) : (S α ∩ both ((q β).1 n)).Finite := by
      simpa only [χ,e.apply_symm_apply] using hs (e.symm (β,n))
    apply (hq α).detects
    rintro ξ (hc | ⟨n,rfl⟩)
    · obtain ⟨i,n,rfl⟩ := mem_iUnion.mp hc
      exact hm _ _
    exact hm _ _
  intro a ha
  let u (j : I) : P := ((a j).1, fun i ↦ (a j).2 i - χ i (a j).1)
  have hu (j) : {i | (u j).2 i ≠ 0}.Countable := by
    change {i | (a j).2 i - χ i (a j).1 ≠ 0}.Countable
    simp_rw [Ne,sub_eq_zero]
    exact ha j
  obtain ⟨α,hα,he⟩ := hb u hu
  obtain ⟨t,p,ht,hp,hz,hw⟩ := (hq α).selected
  have hv (j) : view e (α := α) (fun i ↦ q i.val) (s α j) = proj e α (a j) := by
    rw [hα]
    exact Prod.ext rfl (funext fun i ↦ add_sub_cancel _ _)
  simp_rw [hv] at hp hz
  rw [hα] at hw
  have h (j) (i) (hi : i ∉ before e α) : (a j).2 i = χ i (a j).1 := sub_eq_zero.mp (he j i hi)
  have he' (i) (hi : i ∉ before e α) : ∀ᶠ n in atTop, χ i ((a (t n)).1 - p.1) = 0 := by
    have hle : α ≤ (e i).1 := le_of_not_gt hi
    have hm : (q α).2 ∈ insert (q (e i).1).2 (oldSeq (α := (e i).1) fun j ↦ q j.val) := by
      rcases hle.eq_or_lt with rfl | hlt
      · exact mem_insert _ _
      exact Or.inr ⟨⟨α,hlt⟩,rfl⟩
    filter_upwards [((hq _).compatible (e i).2).1 _ hm] with n hn
    rw [hw n] at hn
    exact hn
  obtain ⟨y,hy,ht',h0⟩ := lift_selection e χ a α h hp he'
  refine ⟨t,y,ht,hy,ht',fun hr ↦ h0 (hz fun n ↦ ?_)⟩
  have hproj : Continuous (proj e α) :=
    continuous_fst.prodMk (continuous_pi fun i ↦ (continuous_apply i.val).comp continuous_snd)
  rw [show (0 : Base e α) = proj e α 0 from rfl]
  have hmem := image_closure_subset_closure_image hproj (mem_image_of_mem _ (hr n))
  rw [← range_comp] at hmem
  exact hmem

end TopologyByExample.OpenProblems.Resolved.PairMasks
