/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.IdealForcing.Basic
public import TopologyByExample.Theorems.LeafBundle028
import Mathlib.Topology.Baire.BaireMeasurable

/-!
# Borel families in selective ultrafilters

A selective ultrafilter has a common pseudointersection for the entire
Borel family of members. The ideal plays no role in this fact.
For the meagre ideal on Cantor space the test characterizes selectivity.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set Filter Function Topology TopologicalSpace MeasureTheory

namespace TopologyByExample.IdealForcing

open UltrafilterProperties Mathias

private abbrev C := ℕ → Bool

/-- The analytic family of sets disjoint from some value of the Borel map
misses the ultrafilter. A homogeneous member therefore almost lies in every value. -/
theorem uniform_pseudointersection {U : Ultrafilter ℕ} (hu : IsSelective U)
    (hfree : (U : Filter ℕ) ≤ cofinite)
    {B : Set (ℕ → Bool)} (hb : IsBorelSet B) {f : (ℕ → Bool) → Set ℕ}
    (hf : ∀ n, IsBorelSet {x | n ∈ f x}) (hm : ∀ x ∈ B, f x ∈ U) :
    ∃ A ∈ U, ∀ x ∈ B, (A \ f x).Finite := by
  let R : Set (C × C) := {p | p.2 ∈ B ∧ ∀ n, p.1 n = true → n ∉ f p.2}
  have hr : MeasurableSet R := by
    have he : R = Prod.snd ⁻¹' B ∩ ⋂ n : ℕ,
        ({p : C × C | p.1 n = true}ᶜ ∪ (Prod.snd ⁻¹' {x | n ∈ f x})ᶜ) := by
      ext p
      simp only [R, mem_ofPred_eq, mem_inter_iff, mem_preimage, mem_iInter, mem_union,
        mem_compl_iff, imp_iff_not_or]
    rw [he]
    refine ((borel_iff.mp hb).preimage measurable_snd).inter (MeasurableSet.iInter fun n ↦ ?_)
    have hc : IsClosed {p : C × C | p.1 n = true} :=
      isClosed_eq ((continuous_apply n).comp continuous_fst) continuous_const
    exact hc.measurableSet.compl.union ((borel_iff.mp (hf n)).preimage measurable_snd).compl
  have : PolishSpace C := {}
  have : PolishSpace (C × C) := {}
  have hr' := completelyRamsey_preimage_of_analytic hu hfree
    (hr.analyticSet.image_of_continuous continuous_fst)
  have hmem (Y : Set ℕ) : encodeSet Y ∈ Prod.fst '' R ↔ ∃ x ∈ B, ∀ n ∈ Y, n ∉ f x := by
    constructor
    · rintro ⟨⟨z, x⟩, ⟨hx, h⟩, hz⟩
      change z = encodeSet Y at hz
      subst z
      exact ⟨x, hx, fun n hn ↦ h n (by simpa [encodeSet])⟩
    · rintro ⟨x, hx, h⟩
      exact ⟨(encodeSet Y, x), ⟨hx, fun n hn ↦ h n (by simpa [encodeSet] using hn)⟩, rfl⟩
  obtain ⟨H, hh, _, hy⟩ := hr' ∅ univ univ_mem
  have hc {D : Set ℕ} (hd : D.Infinite) (he : D ⊆ H) : D ∈ cone ∅ H :=
    ⟨hd, by simp, fun _ hn ↦ Or.inr ⟨he hn, Nat.zero_le _⟩⟩
  rcases hy with hy | hn
  · obtain ⟨x, hx, h⟩ := (hmem H).mp (hy (hc (Mathias.infinite_of_mem hfree hh) Subset.rfl))
    obtain ⟨n, hn, hn'⟩ := U.nonempty_of_mem (inter_mem hh (hm x hx))
    exact (h n hn hn').elim
  · refine ⟨H, hh, fun x hx ↦ ?_⟩
    by_contra hi
    exact hn (hc hi sdiff_subset) ((hmem _).mpr ⟨x, hx, fun _ h ↦ h.2⟩)

/-- The meagre ideal on Cantor space. -/
@[expose] def categoryIdeal : Set (Set (ℕ → Bool)) := {s | IsMeagre s}

/-- Borel generation on Cantor space. -/
theorem category_ideal : IsBorelSigmaIdeal categoryIdeal := meagre_borel_ideal C

private abbrev P := IdealPoset C categoryIdeal

private theorem denseBasis : ∃ p : ℕ → P, ∀ r : P, ∃ n, IdealLe (p n) r := by
  have hb := isBasis_countableBasis C
  have hn : (countableBasis C).Nonempty := by
    obtain ⟨v, hv, _⟩ := hb.exists_subset_of_mem_open (mem_univ (fun _ ↦ true)) isOpen_univ
    exact ⟨v, hv⟩
  obtain ⟨b, h⟩ := (countable_countableBasis C).exists_eq_range hn
  have hm (n) : b n ∈ countableBasis C := h.symm ▸ mem_range_self n
  have ho (n) := hb.isOpen (hm n)
  refine ⟨fun n ↦ ⟨b n, borel_iff.mpr (ho n).measurableSet,
    not_isMeagre_of_isOpen (ho n) (nonempty_of_mem_countableBasis (hm n))⟩, fun r ↦ ?_⟩
  obtain ⟨u, hu, he⟩ := (borel_iff.mp r.property.1).residualEq_isOpen
  have hne : u.Nonempty := by
    by_contra hn'
    rw [not_nonempty_iff_eq_empty.mp hn'] at he
    apply r.property.2
    change ∀ᶠ x in residual C, x ∉ r.val
    filter_upwards [he] with x hx
    exact fun hx' ↦ (hx.mp hx' : False)
  obtain ⟨x, hx⟩ := hne
  obtain ⟨v, hv, _, hsub⟩ := hb.exists_subset_of_mem_open hx hu
  rw [h] at hv
  obtain ⟨n, rfl⟩ := hv
  refine ⟨n, ?_⟩
  change ∀ᶠ x in residual C, x ∉ b n \ r.val
  filter_upwards [he] with y hy
  exact fun h' ↦ h'.2 (hy.mpr (hsub h'.1))

private theorem le_transitive {p q r : P} (hp : IdealLe p q) (hq : IdealLe q r) :
    IdealLe p r := by
  apply (IsMeagre.union hp hq).mono
  intro x hx
  by_cases h : x ∈ q.val
  · exact .inr ⟨h, hx.2⟩
  exact .inl ⟨hx.1, h⟩

/-- A countable basis is dense in the category quotient. Each dense set in
the model therefore has a refinement in the model below every condition. -/
theorem category_proper : IsProperIdealForcing (ℕ → Bool) categoryIdeal := by
  classical
  intro D hD
  obtain ⟨p, hp⟩ := denseBasis
  choose d hd hle using fun s : D ↦ fun n ↦ (hD s.val s.property).1 (p n)
  let F : List (P ⊕ Set P) → P ⊕ Set P
    | Sum.inr s :: l => if hs : s ∈ D then .inl (d ⟨s, hs⟩ l.length) else .inr s
    | _ => .inr ∅
  have refl (r : P) : IdealLe r r := by
    change IsMeagre (r.val \ r.val)
    simp [IsMeagre.empty]
  refine ⟨F, fun M _ hm q _ ↦ ⟨q, refl q, ?_⟩⟩
  intro s hs hsm r _
  obtain ⟨n, hn⟩ := hp r
  let u : D := ⟨s, hs⟩
  refine ⟨d u n, hd u n, ?_, d u n, le_transitive (hle u n) hn, refl _⟩
  have hx := hm (Sum.inr s :: List.replicate n (Sum.inr s)) (by
    intro x hx
    rcases List.mem_cons.mp hx with rfl | h
    · exact hsm
    · exact (List.mem_replicate.mp h).2.symm ▸ hsm)
  simpa only [F, dite_eq_left hs, List.length_replicate, u] using hx

private def keep (b : ℕ → ℕ) (x : C) : Set ℕ :=
  {n | x n = false ∨ ∃ i : {i : Fin n // b i.val = b n}, x i.val.val = true}

private theorem closed_keep (b : ℕ → ℕ) (n : ℕ) : IsClosed {x : C | n ∈ keep b x} := by
  have he : {x : C | n ∈ keep b x} = {x : C | x n = false} ∪
      ⋃ i : {i : Fin n // b i.val = b n}, {x : C | x i.val.val = true} := by
    ext
    simp [keep]
  rw [he]
  exact (isClosed_eq (continuous_apply _) continuous_const).union
    (isClosed_iUnion_of_finite fun _ ↦ isClosed_eq (continuous_apply _) continuous_const)

private theorem keep_selector (b : ℕ → ℕ) (x : C) : InjOn b (keep b x)ᶜ := by
  have h (i j : ℕ) (hi : i ∉ keep b x) (hj : j ∉ keep b x)
      (he : b i = b j) (hlt : i < j) : False := by
    have hx : x i = true := Bool.eq_true_of_not_eq_false fun h ↦ hi (.inl h)
    exact hj (.inr ⟨⟨⟨i, hlt⟩, he⟩, hx⟩)
  intro i hi j hj he
  exact le_antisymm (le_of_not_gt (h _ _ hj hi he.symm))
    (le_of_not_gt (h _ _ hi hj he))

private theorem meagre_keep {b : ℕ → ℕ} {A : Set ℕ} (hb : (b '' A).Infinite) :
    IsMeagre {x : C | (A \ keep b x).Finite} := by
  let E (k : ℕ) := {x : C | ∀ i ∈ A, k < i → i ∈ keep b x}
  have he (k : ℕ) : IsClosed (E k) := by
    have hd : E k = ⋂ i ∈ A, ⋂ (_ : k < i), {x : C | i ∈ keep b x} := by
      ext
      simp [E]
    rw [hd]
    exact isClosed_iInter fun i ↦ isClosed_iInter fun _ ↦ isClosed_iInter fun _ ↦ closed_keep b i
  have hn (k : ℕ) : IsNowhereDense (E k) := by
    change interior (closure (E k)) = ∅
    rw [(he k).closure_eq]
    apply eq_empty_of_forall_notMem
    intro x hx
    obtain ⟨_, ⟨y, m, rfl⟩, hxy, hs⟩ :=
      (PiNat.isTopologicalBasis_cylinders (fun _ ↦ Bool)).exists_subset_of_mem_open
        hx isOpen_interior
    let j := max k m
    obtain ⟨_, ⟨i, hi, rfl⟩, hu⟩ := (hb.sdiff ((finite_Iic j).image b)).nonempty
    have hji : j < i := lt_of_not_ge fun h ↦ hu (mem_image_of_mem _ h)
    let z : C := fun n ↦ if n ≤ j then y n else decide (n = i)
    have hz : z ∈ PiNat.cylinder y m := PiNat.mem_cylinder_iff.mpr fun n h ↦
      ite_eq_left (h.le.trans (le_max_right k m))
    have h := interior_subset (hs hz) i hi ((le_max_left _ _).trans_lt hji)
    rcases h with h | ⟨l, hl⟩
    · simp [z, hji.not_ge] at h
    · have hj : ¬l.val.val ≤ j := fun h ↦ hu ⟨_, h, l.property⟩
      simp [z, hj, l.val.isLt.ne] at hl
  apply (isMeagre_iUnion fun k ↦ (hn k).isMeagre).mono
  intro x hx
  obtain ⟨k, hk⟩ := (show (A \ keep b x).Finite from hx).bddAbove
  exact mem_iUnion.mpr ⟨k, fun i hi h ↦ by_contra fun hn' ↦ h.not_ge (hk ⟨hi, hn'⟩)⟩

/-- Every nonselective ultrafilter fails the test for the meagre ideal.
The map deletes the first coordinate marked true in each partition cell. -/
theorem fails_of_not_selective {U : Ultrafilter ℕ} (h : ¬IsSelective U) :
    ∃ f : (ℕ → Bool) → Set ℕ, (∀ n, IsBorelSet {x | n ∈ f x}) ∧
      (∀ x, f x ∈ U) ∧ ∀ A ∈ U, {x | (A \ f x).Finite} ∈ categoryIdeal := by
  unfold IsSelective at h
  push Not at h
  obtain ⟨b, hb⟩ := h
  refine ⟨keep b, fun n ↦ borel_iff.mpr (closed_keep b n).measurableSet, ?_, ?_⟩
  · intro x
    apply Ultrafilter.compl_notMem_iff.mp
    intro hc
    exact (hb _ hc).2 (keep_selector b x)
  · intro A ha
    apply meagre_keep
    intro hfin
    have he : ∀ᶠ n in (U : Filter ℕ), ∃ k : b '' A, b n = k.val := by
      filter_upwards [ha] with n hn
      exact ⟨⟨b n, mem_image_of_mem _ hn⟩, rfl⟩
    have : Finite (b '' A) := hfin
    obtain ⟨k, hk⟩ := Ultrafilter.eventually_exists_iff.mp he
    obtain ⟨n, hn, hne⟩ := (hb _ hk).1 k.val
    exact hne hn

/-- A Borel family of members of the ultrafilter admits a common
pseudointersection in the ultrafilter on a nonmeagre set of parameters. -/
@[expose] def CategoryTest (U : Ultrafilter ℕ) : Prop :=
  ∀ B : Set (ℕ → Bool), IsBorelSet B → B ∉ categoryIdeal →
    ∀ f : (ℕ → Bool) → Set ℕ, (∀ n, IsBorelSet {x | n ∈ f x}) → (∀ x ∈ B, f x ∈ U) →
      ∃ A ∈ U, {x | x ∈ B ∧ (A \ f x).Finite} ∉ categoryIdeal

/-- Among free ultrafilters, exactly the selective ones pass the category test. -/
theorem categoryTest_iff_selective {U : Ultrafilter ℕ} (hfree : (U : Filter ℕ) ≤ cofinite) :
    CategoryTest U ↔ IsSelective U := by
  constructor
  · intro h
    by_contra hn
    obtain ⟨f, hf, hu, hh⟩ := fails_of_not_selective hn
    obtain ⟨A, ha, hp⟩ := h univ (borel_iff.mpr MeasurableSet.univ) category_ideal.1.2.1
      f hf (fun x _ ↦ hu x)
    exact hp (category_ideal.1.2.2.1 _ _ (hh A ha) fun _ hx ↦ hx.2)
  intro hu B hb hp f hf hm
  obtain ⟨A, ha, hA⟩ := uniform_pseudointersection hu hfree hb hf hm
  exact ⟨A, ha, fun h ↦ hp (category_ideal.1.2.2.1 _ _ h fun x hx ↦ ⟨hx, hA x hx⟩)⟩

end TopologyByExample.IdealForcing
