/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.PrefixCube
import Mathlib.SetTheory.Cardinal.Continuum

/-!
# Boolean flags for countable prescriptions

Over the cube with prefix restrictions add Boolean flags. Each flag
when set makes a countable list of demands on the array and on other
flags. Keeping only the flags in a countable set closed under these
dependencies preserves admissibility.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Set Filter Topology TopologicalSpace Cardinal
open scoped OnePoint

namespace TopologyByExample.FlaggedCube

open ArrayCube

/-- The compactum on which we impose additional tests. -/
abbrev Base := PrefixCube.Space

/-- The array entries and the flags have the same index set. -/
abbrev Key := Bits × Bits

/-- A level and a sequence of positions with their prescribed entry and flag bits. -/
abbrev Demand := OnePoint ℕ × (ℕ → Key) × Bits × Bits

theorem mk_demand : #Bits = #Demand := by
  have : Countable (OnePoint ℕ) := inferInstanceAs (Countable (Option ℕ))
  have : Infinite (OnePoint ℕ) := Infinite.of_injective _ OnePoint.coe_injective
  have hm : #(OnePoint ℕ) = ℵ₀ := mk_eq_aleph0 _
  simp only [Bits, Key, Demand, mk_arrow, mk_prod, lift_id, mk_nat, mk_bool, hm,
    two_power_aleph0, continuum_mul_self, continuum_power_aleph0, aleph0_mul_continuum]

/-- Enumerate the prescriptions, leaving the second component free for copies. -/
def code : Bits ≃ Demand := (Cardinal.eq.mp mk_demand).some

/-- The prescription made by a flag. -/
def request (i : Key) : Demand := code i.1

/-- Evaluation of a prescription. -/
def Meets (d : Demand) (q : Base × Grid) : Prop :=
  q.1.val.1 = d.1 ∧ ∀ n, q.1.val.2 (d.2.1 n) = d.2.2.1 n ∧ q.2 (d.2.1 n) = d.2.2.2 n

/-- Every active flag must have its prescription satisfied. -/
def carrier := {q : Base × Grid | ∀ i, q.2 i = true → Meets (request i) q}

/-- The space of admissible arrays with flags. -/
abbrev Space := ↥carrier

theorem closed_meets (d : Demand) : IsClosed {q | Meets d q} := by
  have hc : Continuous (fun q : Base × Grid ↦ q.1.val) :=
    continuous_subtypeVal.comp continuous_fst
  have he : {q | Meets d q} = {q : Base × Grid | q.1.val.1 = d.1} ∩
      ⋂ n, {q : Base × Grid | q.1.val.2 (d.2.1 n) = d.2.2.1 n} ∩
        {q : Base × Grid | q.2 (d.2.1 n) = d.2.2.2 n} := by
    ext
    simp only [Meets, mem_ofPred_eq, mem_inter_iff, mem_iInter]
  rw [he]
  exact (isClosed_eq hc.fst continuous_const).inter (isClosed_iInter fun n ↦
    (isClosed_eq ((continuous_apply _).comp hc.snd) continuous_const).inter
      (isClosed_eq ((continuous_apply _).comp continuous_snd) continuous_const))

theorem isClosed_carrier : IsClosed carrier := by
  have he : carrier = ⋂ i, {q : Base × Grid | q.2 i ≠ true} ∪
      {q | Meets (request i) q} := by
    ext q
    simp only [carrier, mem_ofPred_eq, mem_iInter, mem_union, imp_iff_not_or]
  rw [he]
  refine isClosed_iInter fun i ↦ IsClosed.union ?_ (closed_meets _)
  have hc : Continuous (fun q : Base × Grid ↦ q.2 i) :=
    (continuous_apply _).comp continuous_snd
  exact (isOpen_discrete ({true} : Set Bool)).isClosed_compl.preimage hc

instance : CompactSpace Space := isCompact_iff_compactSpace.mp isClosed_carrier.isCompact

/-- Turn off every flag. -/
def lift (x : Base) : Space := ⟨(x, fun _ ↦ false), fun _ h ↦ by cases h⟩

theorem continuous_lift : Continuous lift := (continuous_id.prodMk continuous_const).subtype_mk _

theorem lift_injective : Function.Injective lift :=
  Function.LeftInverse.injective (g := fun x : Space ↦ x.val.1) (fun _ ↦ rfl)

instance : Nontrivial Space := lift_injective.nontrivial

theorem containsCantor : ContainsCantorSet Space := by
  obtain ⟨f, hf⟩ := PrefixCube.containsCantor
  exact ⟨_, (continuous_lift.isClosedEmbedding lift_injective).isEmbedding.comp hf⟩

theorem not_countablyManyClopenSets : ¬ CountablyManyClopenSets Space :=
  fun _ ↦ PrefixCube.not_countablyManyClopenSets (CountablyManyClopenSets.image
    continuous_subtypeVal.fst (fun x ↦ ⟨lift x, rfl⟩))

theorem not_selectivelySequentiallyPseudocompact :
    ¬ SelectivelySequentiallyPseudocompactSpace Space := by
  intro h
  have hs : Function.Surjective (fun x : Space ↦ x.val.1) := fun x ↦ ⟨lift x, rfl⟩
  exact PrefixCube.not_selectivelySequentiallyPseudocompact
    (h.dense_image continuous_subtypeVal.fst hs.denseRange)

/-- The indices in the set make demands only at indices in the set. -/
def Stable (D : Set Key) : Prop := ∀ i ∈ D, ∀ n, (request i).2.1 n ∈ D

private def follow (i : Key) : List ℕ → Key
  | [] => i
  | n :: l => (request (follow i l)).2.1 n

theorem enlarge {S : Set Key} (hs : S.Countable) :
    ∃ D : Set Key, S ⊆ D ∧ D.Countable ∧ Stable D := by
  refine ⟨⋃ i ∈ S, range (follow i), fun i hi ↦ mem_iUnion₂.mpr ⟨i, hi, [], rfl⟩,
    hs.biUnion fun i _ ↦ countable_range _, ?_⟩
  intro j hj n
  obtain ⟨i, hi, l, rfl⟩ := mem_iUnion₂.mp hj
  exact mem_iUnion₂.mpr ⟨i, hi, n :: l, rfl⟩

/-- Agreement at the level and on a specified set of array and flag coordinates. -/
def Agrees (D : Set Key) (p q : Base × Grid) : Prop :=
  p.1.val.1 = q.1.val.1 ∧ ∀ i ∈ D, p.1.val.2 i = q.1.val.2 i ∧ p.2 i = q.2 i

theorem Agrees.mono {D E : Set Key} {p q : Base × Grid} (h : Agrees D p q) (he : E ⊆ D) :
    Agrees E p q :=
  ⟨h.1, fun i hi ↦ h.2 i (he hi)⟩

theorem Agrees.meets {D : Set Key} {p q : Base × Grid} (h : Agrees D p q) (hs : Stable D)
    (hp : p ∈ carrier) {i} (hi : i ∈ D) (ht : q.2 i = true) : Meets (request i) q := by
  obtain ⟨hl, he⟩ := hp i ((h.2 i hi).2.trans ht)
  refine ⟨h.1.symm.trans hl, fun n ↦ ?_⟩
  obtain ⟨hx, hy⟩ := h.2 _ (hs i hi n)
  exact ⟨hx.symm.trans (he n).1, hy.symm.trans (he n).2⟩

/-- Restrict the active flags to a given set. -/
def trim (D : Set Key) (t : Grid) : Grid :=
  open Classical in fun i ↦ if i ∈ D then t i else false

theorem trim_eq {D : Set Key} {i} (hi : i ∈ D) (t : Grid) : trim D t i = t i := by
  simp [trim, hi]

theorem valid_trim {D : Set Key} (hs : Stable D) (p : Space) (x : Base)
    (hl : p.val.1.val.1 = x.val.1) (he : EqOn p.val.1.val.2 x.val.2 D) :
    (x, trim D p.val.2) ∈ carrier := by
  have h : Agrees D p.val (x, trim D p.val.2) :=
    ⟨hl, fun _ hi ↦ ⟨he hi, (trim_eq hi _).symm⟩⟩
  intro i hi
  by_cases hj : i ∈ D
  · exact h.meets hs p.property hj hi
  simp [trim, hj] at hi

theorem cylinder {U : Set Space} {p : Space} (hu : U ∈ 𝓝 p) :
    ∃ S : Set Key, S.Countable ∧ ∀ q : Space, Agrees S p.val q.val → q ∈ U := by
  obtain ⟨W, hw, ho, hp⟩ := mem_nhds_iff.mp hu
  obtain ⟨A, ha, rfl⟩ := isOpen_induced_iff.mp ho
  obtain ⟨V, B, hv, hb, hx, ht, hs⟩ := isOpen_prod_iff.mp ha p.val.1 p.val.2 hp
  obtain ⟨N, hn, F, hf⟩ := ArrayCube.cylinder (hv.mem_nhds hx)
  obtain ⟨G, J, hj, hJ⟩ := isOpen_pi_iff.mp hb _ ht
  refine ⟨(F : Set Key) ∪ G, F.countable_toSet.union G.countable_toSet, fun q h ↦
    hw (hs ⟨hf q.val.1 (h.1 ▸ mem_of_mem_nhds hn)
      (fun i hi ↦ (h.2 i (Or.inl hi)).1.symm), hJ ?_⟩)⟩
  exact fun i hi ↦ (h.2 i (Or.inr hi)).2 ▸ (hj i hi).2

end TopologyByExample.FlaggedCube
