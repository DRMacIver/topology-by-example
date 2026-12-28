/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.Resolved.TightModel.Square

/-!
# A capturing matrix from square

Write each initial segment as the union of countably many sets, with
uniform bounds below κ. Over each short club, take unions using one
bound at a time. Thin the uncountable set to keep the bound fixed, then
use coherence at a proper limit point to capture any prescribed countable
subset. Only proper initial segments of a club need the strict size bound.

This file was written by GPT-6.3 Astra (OpenAI's AI model) working under the direction of
Deklan Webster.
-/

@[expose] public noncomputable section

open Set Topology TopologicalSpace Cardinal Order Function
open scoped TopologyByExample

namespace TopologyByExample.TightReflection

open CompactHausdorff OrdinalCombinatorics

variable {κ : Cardinal.{0}} {C : Next κ → Set (Next κ)}

/-- A proper limit point carries a club of size strictly less than κ. -/
theorem SquareClubs.short (h : SquareClubs κ C) (hk : ℵ₀ ≤ κ)
    {a b : Next κ} (hba : b < a) (hb : Approaches (C a) b) : #(C b) < κ := by
  obtain ⟨hc, he⟩ := h.coherent a b hba hb
  obtain ⟨f, hf⟩ := h.order a
  let z : C a := ⟨b, hc⟩
  let i : C b → C a := inclusion (he.subset.trans inter_subset_left)
  let r : C b → Iic (f z) := fun x ↦
    ⟨f (i x), (hf (show i x < z from (he.subset x.property).2)).le⟩
  have hr : Injective r := fun x y h ↦ Subtype.ext
    (congrArg (fun z : C a ↦ z.val) (hf.injective
      (show f (i x) = f (i y) from congrArg Subtype.val h)))
  exact (mk_le_of_injective hr).trans_lt (initial_lt hk _)

/-- For a singular cardinal of countable cofinality, square gives a
capturing matrix at the successor. -/
theorem SquareClubs.capturing (h : SquareClubs κ C) (hκ : ℵ₁ < κ)
    (hcf : κ.ord.cof = ℵ₀) : ∃ M : Next κ → Set (Set (Next κ)), Capturing κ M := by
  classical
  have hk := (aleph0_lt_aleph_one.trans hκ).le
  obtain ⟨e, he⟩ := label_initial hk
  obtain ⟨L, hL, hsize⟩ := exists_cof_eq κ.ord.ToType
  rw [Ordinal.cof_toType, hcf] at hsize
  have : Countable L := (le_aleph0_iff_set_countable.mp hsize.le).to_subtype
  let H (a : Next κ) (n : L) := {x ∈ Iio a | e a x ≤ n.val}
  have hH (a) (n : L) : #(H a n) ≤ #(Iic n.val) := by
    let r : H a n → Iic n.val := fun x ↦ ⟨e a x, x.property.2⟩
    refine mk_le_of_injective (f := r) ?_
    exact fun x y hxy ↦ Subtype.ext (he a x.property.1 y.property.1
      (congrArg Subtype.val hxy))
  let D (a : Next κ) (n : L) := ⋃ b : C a, H b n
  let M (a : Next κ) := {t | #(C a) < κ ∧ t ∈ range (D a)}
  refine ⟨M, fun a ↦ (mk_le_mk_of_subset (show M a ⊆ range (D a) from fun _ h ↦ h.2)).trans
    (mk_range_le.trans (hsize.trans_le hk)), ?_, ?_⟩
  · rintro a _ ⟨hs, n, rfl⟩
    constructor
    · intro x hx
      obtain ⟨b, hb⟩ := mem_iUnion.mp hx
      exact lt_trans (show x < b.val from hb.1) (h.below _ b.property)
    refine mk_iUnion_le_sum_mk.trans_lt ((sum_le_sum _ (fun _ ↦ #(Iic n.val))
      (fun b : C a ↦ hH b n)).trans_lt ?_)
    rw [sum_const']
    exact mul_lt_of_lt hk hs (initial_lt hk n.val)
  intro B hB
  obtain ⟨A, hab, ha, hi⟩ := first_uncountable
    (show ¬ B.Countable from fun h ↦ hB.not_ge (le_aleph0_iff_set_countable.mpr h))
  have hj : ℵ₁ < cof (Next κ) := (hκ.trans (lt_succ κ)).trans_eq (next_cof hk).symm
  obtain ⟨a, has, hlim, hinit, hbd⟩ := upper_cut ha hi hj
  have hco := h.unbounded a hlim
  choose g hg hgt hga using fun x : A ↦ hco.2 x.val (has x.property)
  let F (n : L) := {x : A | x.val ∈ H (g x) n}
  have hn : ∃ n, ¬ (F n).Countable := by
    by_contra! hcount
    apply ha
    refine ((countable_iUnion hcount).image (Subtype.val : A → Next κ)).mono ?_
    intro x hx
    let y : A := ⟨x, hx⟩
    obtain ⟨n, hn, hle⟩ := hL (e (g y) x)
    exact ⟨y, mem_iUnion.mpr ⟨⟨n, hn⟩, hgt y, hle⟩, rfl⟩
  obtain ⟨n, hn⟩ := hn
  let E := Subtype.val '' F n
  have hes : E ⊆ A := Subtype.coe_image_subset _ _
  refine ⟨E, hes.trans hab, fun hc ↦ hn ((hc.preimage Subtype.val_injective).mono
    (subset_preimage_image _ _)), fun t ht hct ↦ ?_⟩
  let s := (Subtype.val : A → Next κ) ⁻¹' t
  have hcs : s.Countable := hct.preimage Subtype.val_injective
  obtain ⟨b, hba, htb⟩ := hbd (g '' s) (image_subset_iff.mpr fun x _ ↦ hga x) (hcs.image g)
  obtain ⟨c, hca, hbc, hc⟩ := proper_limit hco hbd hba
  refine ⟨c, (hinit c hca).mono (inter_subset_inter_left _ hes), D c n,
    ⟨h.short hk hca hc, mem_range_self n⟩, fun x hx ↦ ?_⟩
  obtain ⟨z, hz, rfl⟩ := ht hx
  have hgc : g z ∈ C c := (h.coherent a c hca hc).2.symm.subset
    ⟨hg z, (htb _ (mem_image_of_mem g (show z ∈ s from hx))).trans hbc⟩
  exact mem_iUnion.mpr ⟨⟨g z, hgc⟩, hz⟩

end TopologyByExample.TightReflection
