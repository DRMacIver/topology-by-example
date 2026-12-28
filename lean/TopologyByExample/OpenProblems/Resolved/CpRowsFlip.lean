/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.Spaces.CompactHausdorffBatch12SuslinFedorchuk77
public import TopologyByExample.Theorems.SparseTwin007
public import TopologyByExample.Theorems.OrdinalCardinalities
public import Mathlib.Tactic.Linarith

/-!
# Separating functions over a Cantor cube

Take a minimal closed space over the cube and, for each bit, a minimal closed
correspondence over the graph of the bit flip. Both projections are onto.
A single separating function at one pair then separates the full preimages
of two cylinders differing just at that bit.

This file was written by GPT-6.3 Astra (OpenAI's AI model) working under the direction of
Deklan Webster.
-/

@[expose] public noncomputable section

open Set Function TopologicalSpace Topology Order
open scoped Cardinal

namespace TopologyByExample.OpenProblems.Resolved.BetaCp

open CompactHausdorff

/-- Index the coordinates by the countable ordinals. -/
abbrev Index := OmegaOne

open Cardinal in
/-- Give the bit positions distinct binary addresses. -/
def address : Index ↪ (ℕ → Bool) := by
  apply Classical.choice
  refine (Cardinal.le_def _ _).mp ?_
  rw [Index, OrdinalCardinalities.omegaOne, mk_arrow, lift_id, lift_id, mk_nat, mk_bool,
    two_power_aleph0]
  exact aleph_one_le_continuum

/-- The cube of weight ℵ₁. -/
abbrev Cube := Index → Bool

open scoped Classical in
/-- Reverse one bit. -/
def swapBit (i : Index) (x : Cube) : Cube := fun j ↦ if j = i then !(x j) else x j

private theorem swap_inv (i : Index) (x : Cube) : swapBit i (swapBit i x) = x := by
  funext j
  by_cases h : j = i <;> simp [swapBit, h]

private theorem swap_cont (i : Index) : Continuous (swapBit i) := by
  classical
  refine continuous_pi fun j ↦ ?_
  by_cases h : j = i
  · simpa only [swapBit, ite_eq_left h, Function.comp_def] using
      (continuous_of_discreteTopology (f := Bool.not)).comp
        (continuous_apply (A := fun _ : Index ↦ Bool) j)
  · simpa only [swapBit, ite_eq_right h] using (continuous_apply (A := fun _ : Index ↦ Bool) j)

variable {K : Type} [TopologicalSpace K] [CompactSpace K] [T2Space K]
    {p : K → Cube} {S : Set K}

/-- Minimality of the chosen compact domain above the cube. -/
structure Minimal (p : K → Cube) (S : Set K) : Prop where
  cont : Continuous p
  closed : IsClosed S
  onto : p '' S = univ
  minimal : ∀ T, IsClosed T → T ⊆ S → p '' T = univ → T = S

omit [CompactSpace K] [T2Space K] in
/-- A point over any designated cube point. -/
theorem Minimal.lift (h : Minimal p S) (x : Cube) : ∃ k ∈ S, p k = x :=
  show x ∈ p '' S from h.onto.symm ▸ mem_univ x

private theorem correspondence (h : Minimal p S) (i : Index) :
    ∃ R : Set (K × K), Minimal (fun z ↦ p z.1) R ∧ Prod.fst '' R = S ∧
      Prod.snd '' R = S ∧ ∀ z ∈ R, p z.2 = swapBit i (p z.1) := by
  let P := {z : K × K | z.1 ∈ S ∧ z.2 ∈ S ∧ p z.2 = swapBit i (p z.1)}
  have hP : IsClosed P := (h.closed.preimage continuous_fst).inter
    ((h.closed.preimage continuous_snd).inter (isClosed_eq (h.cont.comp continuous_snd)
      ((swap_cont i).comp (h.cont.comp continuous_fst))))
  let : CompactSpace P := isCompact_iff_compactSpace.mp hP.isCompact
  let q : P → Cube := fun z ↦ p z.val.1
  have cq : Continuous q := (h.cont.comp continuous_fst).comp continuous_subtypeVal
  have sq : Surjective q := by
    intro x
    obtain ⟨a, ha, ea⟩ := h.lift x
    obtain ⟨b, hb, eb⟩ := h.lift (swapBit i (p a))
    exact ⟨⟨(a, b), ha, hb, eb⟩, ea⟩
  obtain ⟨T, ht, st, mt⟩ := exists_minimal_closed_surj cq sq
  let R := Subtype.val '' T
  have rp : R ⊆ P := image_subset_iff.mpr fun z _ ↦ z.prop
  have cr : IsClosed R := (ht.isCompact.image continuous_subtypeVal).isClosed
  have sr : (fun z : K × K ↦ p z.1) '' R = univ := by
    unfold R
    rw [image_image]
    exact st
  have onto (x : Cube) : ∃ z ∈ R, p z.1 = x := by
    change x ∈ (fun z : K × K ↦ p z.1) '' R
    rw [sr]
    trivial
  refine ⟨R, ⟨h.cont.comp continuous_fst, cr, sr, ?_⟩, ?_, ?_, fun z hz ↦ (rp hz).2.2⟩
  · intro U cu hu su
    let V := (Subtype.val : P → K × K) ⁻¹' U
    have ev : Subtype.val '' V = U := image_preimage_eq_of_subset (by
      rw [Subtype.range_val]; exact hu.trans rp)
    have vt : V ⊆ T := by
      intro z hz
      obtain ⟨w, hw, e⟩ := hu hz
      rwa [← Subtype.ext e]
    have sv : q '' V = univ := by rwa [← ev, image_image] at su
    rw [mt V (cu.preimage continuous_subtypeVal) vt sv] at ev
    exact ev.symm
  · refine h.minimal _ (cr.isCompact.image continuous_fst).isClosed
      (image_subset_iff.mpr fun z hz ↦ (rp hz).1) ?_
    rw [image_image]
    exact sr
  · refine h.minimal _ (cr.isCompact.image continuous_snd).isClosed
      (image_subset_iff.mpr fun z hz ↦ (rp hz).2.1) (eq_univ_of_forall fun x ↦ ?_)
    obtain ⟨z, hz, e⟩ := onto (swapBit i x)
    exact ⟨z.2, mem_image_of_mem _ hz, by rw [(rp hz).2.2, e, swap_inv]⟩

omit [T2Space K] in
private theorem cylinder {d : ℕ → Cube} (hd : DenseRange d) (h : Minimal p S)
    {U : Set K} (hu : IsOpen U) {z : K} (hz : z ∈ S) (hz' : z ∈ U) :
    ∃ (m : ℕ) (F : Finset Index), ∀ k ∈ S, (∀ j ∈ F, p k j = d m j) → k ∈ U := by
  let C := S \ U
  have hc : IsClosed C := h.closed.sdiff hu
  have hn : (p '' C)ᶜ.Nonempty := by
    by_contra! he
    have eq := h.minimal C hc sdiff_subset (eq_univ_of_forall fun x ↦ by
      by_contra hx
      have hh : x ∈ (p '' C)ᶜ := hx
      rw [he] at hh
      exact hh)
    exact (show z ∈ C from eq.symm ▸ hz).2 hz'
  have ho := (hc.isCompact.image h.cont).isClosed.isOpen_compl
  obtain ⟨m, hm⟩ := hd.exists_mem_open ho hn
  obtain ⟨F, V, hv, hV⟩ := isOpen_pi_iff.mp ho _ hm
  refine ⟨m, F, fun k hk e ↦ ?_⟩
  by_contra hk'
  exact hV (a := p k) (fun j hj ↦ by rw [e j hj]; exact (hv j hj).2) ⟨k, ⟨hk, hk'⟩, rfl⟩

/-- A countable choice of scales. -/
def radius (n : ℕ) := 1 / (n + 1 : ℝ)

/-- For each bit, choose two cylinders differing there, with separation
witnessed on both full preimages by a single test function. -/
theorem separated {d : ℕ → Cube} (hd : DenseRange d) (h : Minimal p S)
    {Y : Type} (f : Y → K → ℝ) (cf : ∀ y, Continuous (f y))
    (sep : ∀ a b, a ≠ b → ∃ y, f y a ≠ f y b) (i : Index) :
    ∃ (mn : ℕ × ℕ) (F : Finset Index) (y : Y) (v : ℝ), i ∈ F ∧
      (∀ k ∈ S, (∀ j ∈ F, p k j = d mn.1 j) → dist (f y k) v < radius mn.2) ∧
      ∀ k ∈ S, (∀ j ∈ F, p k j = swapBit i (d mn.1) j) →
        5 * radius mn.2 < dist (f y k) v := by
  classical
  obtain ⟨R, hr, l, r, e⟩ := correspondence h i
  obtain ⟨z, hz, -⟩ := hr.lift (fun _ ↦ true)
  have ne : z.2 ≠ z.1 := by
    intro he
    have hh := congrFun (e z hz) i
    simp [he, swapBit] at hh
  obtain ⟨y, hy⟩ := sep _ _ ne
  let v := f y z.1
  obtain ⟨n, hn⟩ := exists_nat_one_div_lt (div_pos (dist_pos.mpr hy) (by norm_num : (0 : ℝ) < 5))
  let U := {w : K × K | dist (f y w.1) v < radius n ∧ 5 * radius n < dist (f y w.2) v}
  have hu : IsOpen U := (isOpen_lt (((cf y).comp continuous_fst).dist continuous_const)
    continuous_const).inter (isOpen_lt continuous_const
      (((cf y).comp continuous_snd).dist continuous_const))
  have hz' : z ∈ U := by
    refine ⟨by rw [show f y z.1 = v from rfl, dist_self]; exact Nat.one_div_pos_of_nat, ?_⟩
    rw [mul_comm]
    exact (lt_div_iff₀ (by norm_num : (0 : ℝ) < 5)).mp hn
  obtain ⟨m, F, hf⟩ := cylinder hd hr hu hz hz'
  refine ⟨(m, n), insert i F, y, v, Finset.mem_insert_self .., ?_, ?_⟩
  · intro k hk he
    obtain ⟨w, hw, rfl⟩ := (show k ∈ Prod.fst '' R by rwa [l])
    exact (hf w hw fun j hj ↦ he j (Finset.mem_insert_of_mem hj)).1
  · intro k hk he
    obtain ⟨w, hw, rfl⟩ := (show k ∈ Prod.snd '' R by rwa [r])
    refine (hf w hw fun j hj ↦ ?_).2
    have ej := he j (Finset.mem_insert_of_mem hj)
    change p w.2 j = swapBit i (d m) j at ej
    rw [e w hw] at ej
    by_cases hji : j = i <;> simpa [swapBit, hji] using ej

end TopologyByExample.OpenProblems.Resolved.BetaCp
