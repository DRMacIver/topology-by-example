/-
Copyright (c) 2026 Evgenii Pavlov. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Evgenii Pavlov
-/
module

public import TopologyByExample.OpenProblems.CpTheoryAndFunctionSpaces
public import TopologyByExample.OpenProblems.SetTheoreticFlagship
import Mathlib.Topology.UrysohnsLemma
import Mathlib.Tactic.Choose

/-!
# Small diagonals and caliber of the pointwise function space

This is the compact Hausdorff case of V. V. Tkachuk, *Small diagonal
of X and calibers of Cp(X)*, Topology and its Applications 251 (2019),
10–17, DOI 10.1016/j.topol.2018.10.011.

A function separating uncountably many pairs with a uniform gap keeps
their closure away from the diagonal. Conversely, compactness lets us
pass from an uncountable family of pairs with closure off the diagonal
to an uncountable subfamily whose two projections have disjoint closures.
Apply this finitely many times to basic neighbourhoods with common
rational target values, then interpolate those values by Urysohn's lemma.

Consequently the two metrizability questions TBE-OP-0816 and TBE-OP-0041
are equivalent.

This file was written by Codex (OpenAI's GPT-6 model) working under the
direction of Evgenii Pavlov.
-/

open Set Topology
open TopologyByExample.OpenProblems.CpTheoryAndFunctionSpaces
open TopologyByExample.OpenProblems.SetTheoreticFlagship

namespace TopologyByExample.OpenProblems.Resolved.CpDiagonal

variable {X I : Type} [TopologicalSpace X]

private def Gap (p : X × X) (f : CpSpace X) : Prop :=
  f.val p.1 < 1 / 3 ∧ 2 / 3 < f.val p.2

private theorem gap [NormalSpace X] [T1Space X] (p : X × X) (h : p.1 ≠ p.2) :
    ∃ f : CpSpace X, Gap p f := by
  obtain ⟨f, hz, ho, -⟩ := exists_continuous_zero_one_of_isClosed
    isClosed_singleton isClosed_singleton (disjoint_singleton.mpr h)
  have hz' : f p.1 = 0 := hz (mem_singleton _)
  have ho' : f p.2 = 1 := ho (mem_singleton _)
  refine ⟨⟨f, f.continuous⟩, ?_⟩
  change f p.1 < 1 / 3 ∧ 2 / 3 < f p.2
  rw [hz', ho']
  norm_num

/-- Caliber ℵ₁ of the function space implies a small diagonal. -/
public theorem small [NormalSpace X] [T1Space X]
    (h : ∀ (ι : Type) (U : ι → Set (CpSpace X)),
      ¬ Countable ι → (∀ i, IsOpen (U i) ∧ (U i).Nonempty) →
      ∃ J : Set ι, ¬ J.Countable ∧ (⋂ i ∈ J, U i).Nonempty) :
    HasSmallDiagonal X := by
  intro S hs hne
  let U (i : S) := {f : CpSpace X | Gap i.val f}
  have ho (i : S) : IsOpen (U i) ∧ (U i).Nonempty := by
    have hc (x : X) : Continuous (fun f : CpSpace X ↦ f.val x) :=
      (continuous_apply x).comp continuous_subtypeVal
    exact ⟨(isOpen_lt (hc _) continuous_const).inter (isOpen_lt continuous_const (hc _)),
      gap i.val (hne _ i.property)⟩
  obtain ⟨J, hj, f, hf⟩ := h S U (fun h' ↦ hs (countable_coe_iff.mp h')) ho
  refine ⟨Subtype.val '' J, fun _ h' ↦ ?_, fun hc ↦ hj
    ((hc.preimage Subtype.val_injective).mono (subset_preimage_image _ _)),
    fun p hp he ↦ ?_⟩
  · obtain ⟨i, _, rfl⟩ := h'
    exact i.property
  · let K := {p : X × X | f.val p.1 ≤ 1 / 3} ∩ {p | 2 / 3 ≤ f.val p.2}
    have hk : IsClosed K :=
      (isClosed_le (f.property.comp continuous_fst) continuous_const).inter
        (isClosed_le continuous_const (f.property.comp continuous_snd))
    have hsub : Subtype.val '' J ⊆ K := by
      rintro _ ⟨i, hi, rfl⟩
      have hg : Gap i.val f := mem_iInter₂.mp hf i hi
      exact ⟨hg.1.le, hg.2.le⟩
    have hm := closure_minimal hsub hk hp
    exact (show ¬ (2 / 3 : ℝ) ≤ 1 / 3 by norm_num)
      (hm.2.trans (he ▸ (show f.val p.1 ≤ 1 / 3 from hm.1)))

private theorem fibre {B : Type} {S : Set I} (hs : ¬ S.Countable) (f : I → B)
    (hc : (f '' S).Countable) : ∃ b, ¬ {i ∈ S | f i = b}.Countable := by
  by_contra! hn
  apply hs
  have hu : (⋃ b ∈ f '' S, {i ∈ S | f i = b}).Countable := hc.biUnion fun b _ ↦ hn b
  apply hu.mono
  intro i hi
  rw [mem_iUnion₂]
  exact ⟨f i, mem_image_of_mem f hi, hi, rfl⟩

private theorem away [T1Space X] (h : HasSmallDiagonal X) (S : Set I) (hs : ¬ S.Countable)
    (p : I → X × X) (hp : ∀ i, (p i).1 ≠ (p i).2) :
    ∃ T ⊆ S, ¬ T.Countable ∧ ∀ z ∈ closure (p '' T), z.1 ≠ z.2 := by
  classical
  by_cases hc : (p '' S).Countable
  · obtain ⟨q, hq⟩ := fibre hs p hc
    have hsub : p '' {i ∈ S | p i = q} ⊆ {q} := image_subset_iff.mpr fun _ hi ↦ hi.2
    have hn : {i ∈ S | p i = q}.Nonempty := by
      by_contra! hem
      exact hq (hem.symm ▸ countable_empty)
    obtain ⟨i, _, hi⟩ := hn
    refine ⟨_, sep_subset _ _, hq, fun z hz ↦ ?_⟩
    have he : z = q := closure_minimal hsub isClosed_singleton hz
    rw [he, ← hi]
    exact hp i
  obtain ⟨W, hw, hunc, hne⟩ := h (p '' S) hc (by rintro _ ⟨i, _, rfl⟩; exact hp i)
  have hs' : p '' (S ∩ p ⁻¹' W) ⊆ W := image_subset_iff.mpr fun _ hi ↦ hi.2
  refine ⟨S ∩ p ⁻¹' W, inter_subset_left, fun hh ↦ hunc ((hh.image p).mono ?_),
    fun z hz ↦ hne z (closure_mono hs' hz)⟩
  intro z hz
  obtain ⟨i, hi, rfl⟩ := hw hz
  exact ⟨i, ⟨hi, hz⟩, rfl⟩

private theorem separate [CompactSpace X] [T2Space X]
    (h : HasSmallDiagonal X) (S : Set I) (hs : ¬ S.Countable)
    (x y : I → X) (hne : ∀ i, x i ≠ y i) :
    ∃ T ⊆ S, ¬ T.Countable ∧ Disjoint (closure (x '' T)) (closure (y '' T)) := by
  classical
  let p (i : I) := (x i, y i)
  obtain ⟨T, hT, ht, hk⟩ := away h S hs p hne
  let W (f : CpSpace X) := {z : X × X | Gap z f}
  have ho (f) : IsOpen (W f) :=
    (isOpen_lt (f.property.comp continuous_fst) continuous_const).inter
      (isOpen_lt continuous_const (f.property.comp continuous_snd))
  obtain ⟨F, hF⟩ := isClosed_closure.isCompact.elim_finite_subcover W ho
    (show closure (p '' T) ⊆ ⋃ f, W f from fun z hz ↦ mem_iUnion.mpr (gap z (hk z hz)))
  have hex : ∃ f ∈ F, ¬ (T ∩ p ⁻¹' W f).Countable := by
    by_contra! hn
    refine ht ((F.countable_toSet.biUnion fun f hf ↦ hn f hf).mono fun i hi ↦ ?_)
    obtain ⟨f, hf, hfi⟩ := mem_iUnion₂.mp (hF (subset_closure (mem_image_of_mem p hi)))
    exact mem_iUnion₂.mpr ⟨f, hf, hi, hfi⟩
  obtain ⟨f, _, hf⟩ := hex
  refine ⟨_, inter_subset_left.trans hT, hf, disjoint_left.mpr fun z hx hy ↦ ?_⟩
  have hl : x '' (T ∩ p ⁻¹' W f) ⊆ {a | f.val a ≤ 1 / 3} :=
    image_subset_iff.mpr fun i hi ↦ (show Gap (p i) f from hi.2).1.le
  have hr : y '' (T ∩ p ⁻¹' W f) ⊆ {a | 2 / 3 ≤ f.val a} :=
    image_subset_iff.mpr fun i hi ↦ (show Gap (p i) f from hi.2).2.le
  have lo : f.val z ≤ 1 / 3 := closure_minimal hl (isClosed_le f.property continuous_const) hx
  have hi : 2 / 3 ≤ f.val z := closure_minimal hr (isClosed_le continuous_const f.property) hy
  exact (show ¬ (2 / 3 : ℝ) ≤ 1 / 3 by norm_num) (hi.trans lo)

private theorem coordinates [CompactSpace X] [T2Space X] (h : HasSmallDiagonal X)
    {n : ℕ} (x : I → Fin n ↪ X) (S : Set I) (hs : ¬ S.Countable)
    (E : Finset (Fin n × Fin n)) :
    ∃ T ⊆ S, ¬ T.Countable ∧ ∀ p ∈ E, p.1 ≠ p.2 →
      Disjoint (closure ((fun i ↦ x i p.1) '' T)) (closure ((fun i ↦ x i p.2) '' T)) := by
  classical
  induction E using Finset.induction_on with
  | empty => exact ⟨S, Subset.rfl, hs, by simp⟩
  | @insert p E _ ih =>
    obtain ⟨T, ht, hunc, hsep⟩ := ih
    by_cases hne : p.1 = p.2
    · refine ⟨T, ht, hunc, fun q hq hne' ↦ hsep q ?_ hne'⟩
      exact (Finset.mem_insert.mp hq).resolve_left fun he ↦ hne' (he.symm ▸ hne)
    obtain ⟨V, hv, hv', hd⟩ := separate h T hunc (fun i ↦ x i p.1) (fun i ↦ x i p.2)
      fun i ↦ (x i).injective.ne hne
    refine ⟨V, hv.trans ht, hv', fun q hq hne' ↦ ?_⟩
    rcases Finset.mem_insert.mp hq with rfl | hq'
    · exact hd
    exact (hsep q hq' hne').mono (closure_mono (image_mono hv)) (closure_mono (image_mono hv))

private theorem interpolate [NormalSpace X] {n : ℕ} (A : Fin n → Set X)
    (ha : ∀ j, IsClosed (A j)) (hd : Pairwise (fun j k ↦ Disjoint (A j) (A k)))
    (q : Fin n → ℚ) : ∃ g : CpSpace X, ∀ j, ∀ x ∈ A j, g.val x = q j := by
  classical
  let B (j : Fin n) := ⋃ k ∈ ({j} : Set (Fin n))ᶜ, A k
  have hc (j : Fin n) : IsClosed (B j) := (toFinite _).isClosed_biUnion fun k _ ↦ ha k
  have sep (j : Fin n) : Disjoint (B j) (A j) := by
    refine disjoint_left.mpr fun x hx hj ↦ ?_
    obtain ⟨k, hk, hmem⟩ := mem_iUnion₂.mp hx
    exact disjoint_left.mp (hd (show k ≠ j from hk)) hmem hj
  choose f hz ho _ using fun j ↦ exists_continuous_zero_one_of_isClosed (hc j) (ha j) (sep j)
  let g (x : X) := ∑ j, (q j : ℝ) * f j x
  have hg : Continuous g := continuous_finsetSum _ fun j _ ↦
    continuous_const.mul (f j).continuous
  refine ⟨⟨g, hg⟩, fun j x hx ↦ ?_⟩
  change ∑ k, (q k : ℝ) * f k x = (q j : ℝ)
  rw [Finset.sum_eq_single j]
  · rw [show f j x = 1 from ho j hx, mul_one]
  · intro k _ hne
    have hm : x ∈ B k := mem_iUnion₂.mpr ⟨j, hne.symm, hx⟩
    rw [show f k x = 0 from hz k hm, mul_zero]
  · simp

private abbrev Pattern := Σ n : ℕ, Fin n → ℚ

private theorem cylinder (U : Set (CpSpace X)) (ho : IsOpen U) (hn : U.Nonempty) :
    ∃ p : Pattern, ∃ x : Fin p.1 ↪ X, ∀ f : CpSpace X, (∀ j, f.val (x j) = p.2 j) → f ∈ U := by
  classical
  obtain ⟨f, hf⟩ := hn
  have hi : IsInducing (Subtype.val : CpSpace X → X → ℝ) := ⟨rfl⟩
  obtain ⟨V, hv, rfl⟩ := hi.isOpen_iff.mp ho
  obtain ⟨F, W, hw, hF⟩ := isOpen_pi_iff.mp hv f.val hf
  let e := (Fintype.equivFin F).symm
  choose q hq using fun i ↦ Rat.denseRange_cast.exists_mem_open
    (hw (e i).val (e i).property).1 ⟨_, (hw (e i).val (e i).property).2⟩
  refine ⟨⟨_, q⟩, ⟨fun i ↦ (e i).val, Subtype.val_injective.comp e.injective⟩, fun g hg ↦
    hF fun x hx ↦ ?_⟩
  obtain ⟨i, hi⟩ := e.surjective ⟨x, hx⟩
  have he : (e i).val = x := congrArg Subtype.val hi
  rw [← he, show g.val (e i).val = (q i : ℝ) from hg i]
  exact hq i

/-- A compact Hausdorff space with a small diagonal has caliber ℵ₁
in its pointwise function space. -/
public theorem caliber [CompactSpace X] [T2Space X] (h : HasSmallDiagonal X)
    (ι : Type) (U : ι → Set (CpSpace X)) (hι : ¬ Countable ι)
    (hu : ∀ i, IsOpen (U i) ∧ (U i).Nonempty) :
    ∃ J : Set ι, ¬ J.Countable ∧ (⋂ i ∈ J, U i).Nonempty := by
  classical
  choose p hp using fun i ↦ cylinder (U i) (hu i).1 (hu i).2
  obtain ⟨q, hq⟩ := fibre (S := univ) (fun hc ↦ hι (countable_univ_iff.mp hc)) p
    (to_countable _)
  let S := {i ∈ univ | p i = q}
  have hex (i : S) : ∃ x : Fin q.1 ↪ X,
      ∀ f : CpSpace X, (∀ j, f.val (x j) = q.2 j) → f ∈ U i.val := by
    rw [← i.property.2]
    exact hp i.val
  choose x hx using hex
  have hs : ¬ (univ : Set S).Countable :=
    fun hc ↦ hq (countable_coe_iff.mp (countable_univ_iff.mp hc))
  obtain ⟨T, _, ht, hd⟩ := coordinates h x _ hs Finset.univ
  let A (j : Fin q.1) := closure ((fun i ↦ x i j) '' T)
  have hd' : Pairwise (fun j k ↦ Disjoint (A j) (A k)) :=
    fun j k hjk ↦ hd (j, k) (Finset.mem_univ _) hjk
  obtain ⟨g, hg⟩ := interpolate A (fun _ ↦ isClosed_closure) hd' q.2
  refine ⟨Subtype.val '' T, fun hc ↦ ht
    ((hc.preimage Subtype.val_injective).mono (subset_preimage_image _ _)), g,
    mem_iInter₂.mpr ?_⟩
  rintro _ ⟨i, hi, rfl⟩
  exact hx i g fun j ↦ hg j _ (subset_closure (mem_image_of_mem _ hi))

/-- TBE-OP-0816 is equivalent to Hušek's small diagonal problem, TBE-OP-0041. -/
public theorem equivalent :
    CompactCpCaliberAlephOneImpliesMetrizable ↔ HusekSmallDiagonalMetrizable := by
  constructor
  · intro h X t hc ht hs
    exact h X inferInstance hc ht (caliber hs)
  · intro h X t _ hc ht hcal
    exact h X hc ht (small hcal)

end TopologyByExample.OpenProblems.Resolved.CpDiagonal
