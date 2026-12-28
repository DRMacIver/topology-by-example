/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Operators.StrongFrechetCompactFibres
public import TopologyByExample.Spaces.PsiExamples
import Mathlib.Topology.Baire.Lemmas

/-!
# Strong selection for the compactified Ψ-space of all binary branches

Labelling each finite string by an infinite extension gives a continuous
map into Cantor space with compact fibres. Strict selection fails by a
Baire argument with antichains of finite strings.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Set Filter Topology Function

namespace TopologyByExample.PsiPartitions.FullTree

open Ellentuck PsiSpace

/-- The coded family of all infinite branches. -/
abbrev tree := branches (univ : Set Bits)

/-- The points of the corresponding Ψ-space. -/
abbrev Ground := tree.Space

/-- The label of an infinite branch in the family of traces. -/
def tip (x : Bits) : range tree.trace := ⟨range (prefixCode x), ⟨⟨x, trivial⟩, rfl⟩⟩

/-- Choose a representation for each prefix code. For numbers which code
no string, choose distinct labels. -/
def repr (n : ℕ) : Bits × ℕ := by
  classical
  exact if h : ∃ p : Bits × ℕ, prefixCode p.1 p.2 = n then h.choose
    else (fun i ↦ decide (i = n), 0)

/-- A canonical representative reproduces the code it represents. -/
theorem repr_code (x : Bits) (k : ℕ) :
    prefixCode (repr (prefixCode x k)).1 (repr (prefixCode x k)).2 = prefixCode x k := by
  have h : ∃ p : Bits × ℕ, prefixCode p.1 p.2 = prefixCode x k := ⟨(x, k), rfl⟩
  simpa only [repr, dite_eq_left h] using h.choose_spec

/-- The representative has the specified length. -/
theorem repr_length (x : Bits) (k : ℕ) : (repr (prefixCode x k)).2 = k :=
  prefixCode_length (repr_code x k)

private def label : Ground → Bits
  | nat n => (repr n).1
  | point A => A.property.choose.val

private theorem trace_label (A : range tree.trace) :
    A.val = range (prefixCode (label (point A))) := A.property.choose_spec.symm

private theorem continuous_label : Continuous label := by
  rw [continuous_def]
  intro U ho
  refine isOpen_iff.mpr fun A ha ↦ ?_
  obtain ⟨_, ⟨z, k, rfl⟩, hk, hs⟩ :=
    (PiNat.isTopologicalBasis_cylinders (fun _ ↦ Bool)).exists_subset_of_mem_open
      (show label (point A) ∈ U from ha) ho
  rw [← PiNat.mem_cylinder_iff_eq.mp hk] at hs
  refine ((finite_Iio k).image (prefixCode (label (point A)))).subset ?_
  rintro n ⟨hn, hn'⟩
  rw [trace_label] at hn
  obtain ⟨m, rfl⟩ := hn
  refine ⟨m, ?_, rfl⟩
  change m < k
  by_contra! hm
  apply hn'
  apply hs
  refine PiNat.mem_cylinder_iff.mpr fun i hi ↦ ?_
  apply prefixCode_agree (repr_code (label (point A)) m)
  rw [repr_length]
  exact hi.trans_le hm

private theorem compact_label (x : Bits) : IsCompact (label ⁻¹' {x}) := by
  let U := basic (tip x) ∅
  have hsub : (label ⁻¹' {x} \ U).Subsingleton := by
    have aux (p : Ground) (hp : p ∈ label ⁻¹' {x} \ U) :
        ∃ n : ℕ, p = nat n ∧ (fun i ↦ decide (i = n)) = x := by
      have hx : label p = x := hp.1
      cases p with
      | point A =>
        have he : A = tip x := Subtype.ext ((trace_label A).trans (by rw [hx]; rfl))
        exact (hp.2 (inr_mem_basic_iff.mpr he)).elim
      | nat n =>
        refine ⟨n, rfl, ?_⟩
        have hn : ¬ ∃ p : Bits × ℕ, prefixCode p.1 p.2 = n := by
          rintro ⟨⟨y, k⟩, rfl⟩
          apply hp.2
          refine inl_mem_basic_iff.mpr ⟨?_, Finset.notMem_empty _⟩
          change prefixCode y k ∈ range (prefixCode x)
          rw [← hx]
          exact ⟨_, repr_code y k⟩
        simpa only [label, repr, dite_eq_right hn] using hx
    intro p hp q hq
    obtain ⟨n, rfl, hn⟩ := aux p hp
    obtain ⟨m, rfl, hm⟩ := aux q hq
    have e : n = m := by simpa using congrFun (hn.trans hm.symm) n
    rw [e]
  exact ((isCompact_basic (tip x) ∅).union hsub.finite.isCompact).of_isClosed_subset
    (isClosed_singleton.preimage continuous_label)
    (fun _ hx ↦ or_iff_not_imp_left.mpr fun hu ↦ ⟨hx, hu⟩)

/-- The one-point compactification of the full binary branch space is strongly Fréchet. -/
theorem compact_stronglyFrechet : StronglyFrechetUrysohn (OnePoint Ground) := by
  have : T2Space Ground := tree.t2Space
  exact StrictlyFrechetUrysohn.of_firstCountable.strong.onePoint_of_compact_fibres
    continuous_label compact_label

private def extend (n k : ℕ) : Bits := fun i ↦
  if i < (repr n).2 then (repr n).1 i else decide (i = (repr n).2 + k)

private def node (n k : ℕ) : ℕ := prefixCode (extend n k) ((repr n).2 + k + 1)

private theorem node_injective (n : ℕ) : Injective (node n) :=
  fun _ _ h ↦ Nat.add_left_cancel (Nat.succ.inj (prefixCode_length h))

private theorem nodes_in_branch {x : Bits} {n i j : ℕ}
    (hi : node n i ∈ range (prefixCode x)) (hj : node n j ∈ range (prefixCode x)) : i ≤ j := by
  by_contra! h
  obtain ⟨_, he⟩ := hi
  obtain ⟨_, he'⟩ := hj
  have hm : (repr n).2 + j < (repr n).2 + i + 1 :=
    Nat.lt_succ_of_le (Nat.add_le_add_left h.le _)
  have eq := (prefixCode_agree he.symm hm).trans
    (prefixCode_agree he'.symm (Nat.lt_succ_self _)).symm
  simp [extend, h.ne] at eq

private def row (n : ℕ) : Set Ground := nat '' range (node n)

private theorem closed_row (n : ℕ) : IsClosed (row n) := by
  rw [← isOpen_compl_iff]
  refine isOpen_iff.mpr fun A _ ↦ ?_
  obtain ⟨x, hx⟩ := A.property
  apply Set.Subsingleton.finite
  have aux (k : ℕ) (hk : k ∈ A.val \ nat ⁻¹' (row n)ᶜ) :
      k ∈ range (prefixCode x.val) ∧ k ∈ range (node n) := by
    refine ⟨show k ∈ tree.trace x from hx.symm ▸ hk.1, ?_⟩
    obtain ⟨l, hl, h⟩ := not_not.mp hk.2
    exact nat.inj h ▸ hl
  intro a ha b hb
  obtain ⟨hi, i, rfl⟩ := aux a ha
  obtain ⟨hj, j, rfl⟩ := aux b hb
  exact congrArg (node n) (le_antisymm (nodes_in_branch hi hj) (nodes_in_branch hj hi))

private theorem infty_mem_closure_row (n : ℕ) :
    OnePoint.infty ∈ closure (OnePoint.some '' row n) := by
  rw [mem_closure_iff_nhds]
  intro U hu
  obtain ⟨K, hK, hKU⟩ := OnePoint.hasBasis_nhds_infty.mem_iff.mp hu
  have hn : ¬ row n ⊆ K := by
    intro h
    have hc := hK.2.of_isClosed_subset (closed_row n) h
    have hd : IsDiscrete (row n) := by
      refine isDiscrete_iff_forall_mem_exists_isOpen.mpr ?_
      rintro _ ⟨a, ha, rfl⟩
      exact ⟨_, isOpen_singleton_nat a, inter_eq_self_of_subset_left
        (singleton_subset_iff.mpr (mem_image_of_mem _ ha))⟩
    exact infinite_range_of_injective (node_injective n)
      (Finite.of_finite_image (hc.finite hd) (fun _ _ _ _ h ↦ nat.inj h))
  obtain ⟨p, hp, hpk⟩ := not_subset.mp hn
  exact ⟨_, hKU (Or.inl ⟨p, hpk, rfl⟩), mem_image_of_mem _ hp⟩

private theorem branch_of_selection (b : ℕ → ℕ) :
    ∃ x : Bits, ∀ k, ∃ n ≥ k, node n (b n) ∈ range (prefixCode x) := by
  let C (n : ℕ) := PiNat.cylinder (extend n (b n)) ((repr n).2 + b n + 1)
  let U (k : ℕ) := ⋃ n ≥ k, C n
  have ho (k : ℕ) : IsOpen (U k) :=
    isOpen_iUnion fun n ↦ isOpen_iUnion fun _ ↦ PiNat.isOpen_cylinder (fun _ ↦ Bool) _ _
  have hd (k : ℕ) : Dense (U k) := by
    intro x
    rw [mem_closure_iff]
    intro V hv hx
    obtain ⟨_, ⟨z, m, rfl⟩, hm, hs⟩ :=
      (PiNat.isTopologicalBasis_cylinders (fun _ ↦ Bool)).exists_subset_of_mem_open hx hv
    rw [← PiNat.mem_cylinder_iff_eq.mp hm] at hs
    have ht : Tendsto (prefixCode x) atTop atTop := by
      rw [← Nat.cofinite_eq_atTop]
      exact (prefixCode_injective x).tendsto_cofinite
    obtain ⟨l, hl, hk⟩ := ((eventually_ge_atTop m).and (ht.eventually
      (eventually_ge_atTop k))).exists
    let n := prefixCode x l
    refine ⟨extend n (b n), hs (PiNat.mem_cylinder_iff.mpr fun i hi ↦ ?_),
      mem_iUnion₂.mpr ⟨n, hk, PiNat.self_mem_cylinder _ _⟩⟩
    have hil : i < (repr n).2 := by rw [repr_length x l]; exact hi.trans_le hl
    rw [extend, ite_eq_left hil]
    exact prefixCode_agree (repr_code x l) hil
  obtain ⟨x, hx⟩ := (dense_iInter_of_isOpen_nat ho hd).nonempty
  refine ⟨x, fun k ↦ ?_⟩
  obtain ⟨n, hn, hc⟩ := mem_iUnion₂.mp (mem_iInter.mp hx k)
  refine ⟨n, hn, (repr n).2 + b n + 1, ?_⟩
  unfold node prefixCode bitPrefix
  congr 2
  exact funext fun i ↦ PiNat.mem_cylinder_iff.mp hc i i.isLt

/-- No strict selection is possible for the antichains above all finite strings. -/
theorem compact_not_strictlyFrechet : ¬ StrictlyFrechetUrysohn (OnePoint Ground) := by
  intro h
  have : T2Space Ground := tree.t2Space
  obtain ⟨a, ha, ht⟩ := h (fun n ↦ OnePoint.some '' row n) _ infty_mem_closure_row
  have aux (n : ℕ) : ∃ k, OnePoint.some (nat (node n k)) = a n := by
    obtain ⟨_, ⟨_, ⟨k, rfl⟩, rfl⟩, he⟩ := ha n
    exact ⟨k, he⟩
  choose b hb using aux
  obtain ⟨x, hx⟩ := branch_of_selection b
  have hc := isCompact_basic (tip x) ∅
  have ho := OnePoint.isOpen_compl_image_coe.mpr ⟨hc.isClosed, hc⟩
  obtain ⟨k, hk⟩ := eventually_atTop.1 (ht.eventually
    (ho.eventually_mem OnePoint.infty_notMem_image_coe))
  obtain ⟨n, hn, hm⟩ := hx k
  exact hk n hn ⟨_, inl_mem_basic_iff.mpr ⟨hm, Finset.notMem_empty _⟩, hb n⟩

end TopologyByExample.PsiPartitions.FullTree
