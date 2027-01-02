/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.Resolved.CondensedTopology.SingularSplit.Array
public import TopologyByExample.Forcing.Preservation.CCC
import TopologyByExample.Forcing.Combinatorics.DeltaSystem
import TopologyByExample.Forcing.PartitionForcing.Definability

/-!
# Generic filters and the chain condition for the product

A coordinate is generic for the corresponding factor. The product has
the countable chain condition if the factors have a uniform countable
coloring such that each color class is linked.

This file was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.OpenProblems.CondensedTopology.SplitModel.Factors

open Forcing Forcing.TransitiveModel

variable {V : Set ZFSet.{u}} [TransitiveModel V] (A : Factors V)
  {p q i x D C : ZFSet.{u}} {G : Set ZFSet.{u}}

/-- A single coordinate of a filter on the product. -/
def project (i : ZFSet.{u}) (G : Set ZFSet.{u}) : Set ZFSet.{u} :=
  {x | ∃ p ∈ G, i ∈ dom p ∧ (A.part i).Le (apply p i) x}

/-- Any strengthening of a coordinate lifts. New coordinates can be added. -/
theorem put (hp : p ∈ A.product.P) (hi : i ∈ A.I) (hx : x ∈ (A.part i).P)
    (he : i ∈ dom p → (A.part i).Le x (apply p i)) :
    ∃ q, A.product.Le q p ∧ i ∈ dom q ∧ apply q i = x := by
  let R (j y : ZFSet.{u}) := (j = i → y = x) ∧ (j ∈ dom p → (A.part j).Le y (apply p j))
  let S := insert i {j | j ∈ dom p}
  have hI (j) (h : j ∈ S) := h.elim (fun he ↦ he.symm ▸ hi) (fun h ↦ (A.at_label hp h).1)
  obtain ⟨q, hq, hd, hq'⟩ := A.assemble ((A.finite hp).insert i) hI R (by
    intro j hj
    by_cases h : j = i
    · subst j; exact ⟨_, hx, fun _ ↦ rfl, he⟩
    have hy := (A.at_label hp (hj.resolve_left h)).2
    exact ⟨_, hy, fun he ↦ (h he).elim, fun _ ↦ .refl hy⟩)
  exact ⟨q, A.le_iff.2 ⟨hq, hp, fun j hj ↦ ⟨(hd j).2 (Or.inr hj),
    (A.at_label hp hj).1, (hq' j (Or.inr hj)).2 hj⟩⟩, (hd i).2 (Or.inl rfl),
    (hq' i (Or.inl rfl)).1 rfl⟩

theorem meets (hi : i ∈ A.I) (hG : IsGeneric A.product G)
    (hD : D ∈ V) (hd : (A.part i).IsDense D) : ∃ x ∈ A.project i G, x ∈ D := by
  have hiV := trans A.memI hi
  let Q (p : ZFSet.{u}) := i ∈ dom p ∧ apply p i ∈ D
  have hQ : Definable1 V Q := by unfold Q; zfdef
  obtain ⟨p, hp, ⟨hpi, hpD⟩, _⟩ := hG.meets_definable_denseBelow hG.one_mem hQ (by
    intro q hq _
    have ht : ∃ x ∈ D, x ∈ (A.part i).P ∧ (i ∈ dom q → (A.part i).Le x (apply q i)) := by
      by_cases he : i ∈ dom q
      · obtain ⟨x, hx, hxq⟩ := hd _ (A.at_label hq he).2
        exact ⟨x, hx, hxq.mem_left, fun _ ↦ hxq⟩
      obtain ⟨x, hx, hxq⟩ := hd _ (A.part i).one_mem_P
      exact ⟨x, hx, hxq.mem_left, fun h ↦ (he h).elim⟩
    obtain ⟨x, hx, hxP, he⟩ := ht
    obtain ⟨r, hr, hri, rfl⟩ := A.put hq hi hxP he
    exact ⟨r, hr.mem_left, hr, hri, hx⟩)
  exact ⟨_, ⟨p, hp, hpi, .refl (A.at_label (hG.subset hp) hpi).2⟩, hpD⟩

/-- The generic at each coordinate is generic over the entire earlier model. -/
theorem generic (hi : i ∈ A.I) (hG : IsGeneric A.product G) :
    IsGeneric (A.part i) (A.project i G) where
  subset := by rintro _ ⟨_, _, _, h⟩; exact h.mem_right
  one_mem := by
    obtain ⟨x, ⟨p, hp, hpi, h⟩, _⟩ := A.meets hi hG (A.part i).P_mem
      (fun x hx ↦ ⟨x, hx, .refl hx⟩)
    exact ⟨p, hp, hpi, (A.part i).le_one _ h.mem_left⟩
  upward := by
    rintro _ _ ⟨p, hp, hpi, h⟩ _ k
    exact ⟨p, hp, hpi, h.trans k⟩
  directed := by
    rintro _ _ ⟨p, hp, hpi, hpx⟩ ⟨q, hq, hqi, hqy⟩
    obtain ⟨r, hr, hrp, hrq⟩ := hG.directed hp hq
    have h := (A.le_iff.1 hrp).2.2 i hpi
    exact ⟨_, ⟨r, hr, h.1, .refl h.2.2.mem_left⟩, h.2.2.trans hpx,
      ((A.le_iff.1 hrq).2.2 i hqi).2.2.trans hqy⟩
  meets_dense := fun _ hD hd ↦ A.meets hi hG hD hd

/-- A uniform countable coloring into linked classes implies the chain condition
of the finite support product in the model. -/
theorem ccc (hC : C ∈ V) (hc : IsCountableIn V C)
    {R : ZFSet.{u} → ZFSet.{u} → Prop} (hR : Definable2 V R)
    (color : ∀ i ∈ A.I, ∀ p ∈ (A.part i).P, ∃ c ∈ C, R p c)
    (linked : ∀ i ∈ A.I, ∀ p ∈ (A.part i).P, ∀ q ∈ (A.part i).P, ∀ c ∈ C, R p c → R q c →
      (A.part i).Compat p q) : HasCCC V A.product := by
  intro T hT ht
  by_contra hu
  have hI := A.memI
  obtain ⟨F, hF, hfunc, he⟩ := exists_selector_of_definable hT (finSubsetsIn_mem hI)
    (P := fun p d ↦ d = dom p) (by zfdef) fun p hp ↦ by
      have hm := ht.1 hp
      exact ⟨_, mem_finSubsetsIn_of_finite hI (A.finite hm) (fun _ h ↦ (A.at_label hm h).1), rfl⟩
  obtain ⟨S, hS, hs, hs', r, hr, hrf, _, hd⟩ :=
    exists_uncountable_delta_subset hT hI hF hu hfunc
  let L (c p : ZFSet.{u}) := ∀ i ∈ r, i ∈ dom p → ∃ a ∈ C, ZFSet.pair i a ∈ c ∧
    R (apply p i) a ∧ ∀ b ∈ C, ZFSet.pair i b ∈ c → b = a
  have hl : Definable2 V L := by unfold L; zfdef [hR]
  have hrc := prod_mem hr hC
  have hcount := isCountableIn_finSubsetsIn hrc
    (isCountableIn_prod hr hC (isCountableIn_of_isFiniteIn hr hrf) hc)
  obtain ⟨c, hcm, hlarge⟩ := exists_uncountable_fibre hS (finSubsetsIn_mem hrc) hs' hcount hl (by
    intro p hp
    have hm := ht.1 (hs hp)
    let t := {i | i ∈ r ∧ i ∈ dom p}
    have hfin : t.Finite := hrf.finite.subset fun _ h ↦ h.1
    choose a ha ha' using fun i (h : i ∈ t) ↦
      color i (A.at_label hm h.2).1 _ (A.at_label hm h.2).2
    have : Finite t := hfin.to_subtype
    let graph (i : t) := ZFSet.pair i.val (a i.val i.property)
    obtain ⟨c, hcm, heq⟩ := exists_mem_finSubsetsIn hrc (Set.finite_range graph) (by
      rintro _ ⟨i, rfl⟩
      exact ZFSet.pair_mem_prod.2 ⟨i.property.1, ha _ i.property⟩)
    refine ⟨c, hcm, fun i hi hpi ↦ ?_⟩
    have hh : i ∈ t := ⟨hi, hpi⟩
    refine ⟨_, ha _ hh, (heq _).2 ⟨⟨i, hh⟩, rfl⟩, ha' _ hh, fun b _ hb ↦ ?_⟩
    obtain ⟨⟨j, hj⟩, he⟩ := (heq _).1 hb
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.1 he
    rfl)
  have hcV := trans (finSubsetsIn_mem hrc) hcm
  have hmem := sep_mem_of_definable (P := L c) (by zfdef [hl]) hS
  apply hlarge
  refine isCountableIn_of_finite hmem (Set.Subsingleton.finite ?_)
  intro p hp q hq
  by_contra hne
  obtain ⟨hpS, hpc⟩ := ZFSet.mem_sep.1 hp
  obtain ⟨hqS, hqc⟩ := ZFSet.mem_sep.1 hq
  have hpT := hs hpS
  have hqT := hs hqS
  have heq := hd p hpS q hqS hne
  rw [he p hpT, he q hqT] at heq
  apply ht.2 p hpT q hqT hne
  refine (A.compat_iff (ht.1 hpT) (ht.1 hqT)).2 fun i hpi hqi ↦ ?_
  have hir : i ∈ r := heq ▸ ZFSet.mem_inter.2 ⟨hpi, hqi⟩
  obtain ⟨a, ha, hca, hpa, unique⟩ := hpc i hir hpi
  obtain ⟨b, hb, hcb, hqb, _⟩ := hqc i hir hqi
  obtain rfl := unique b hb hcb
  exact linked i (A.at_label (ht.1 hpT) hpi).1 _ (A.at_label (ht.1 hpT) hpi).2
    _ (A.at_label (ht.1 hqT) hqi).2 _ ha hpa hqb

end TopologyByExample.OpenProblems.CondensedTopology.SplitModel.Factors
