/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.PowerRowsFaces
public import TopologyByExample.Spaces.PowerRowsReflection
import TopologyByExample.Spaces.MooreLSpace.HereditarilyLindelof
import all TopologyByExample.Spaces.WideLindelof

/-!
# Hereditary Lindelöfness of all finite powers

Use the lower powers to discard repeated and bounded coordinates in
a putative uncountable right-separated family. A Δ-system of its finite
supports then reduces separation to the simultaneous pattern lemma.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public section

open Set Function Cardinal TopologicalSpace

namespace TopologyByExample.PowerRows

open WideLindelof

variable {m : Matrix} {n : ℕ}

private theorem support {U : Set (Fin n → m.space)}
    (hu : IsOpen U) {x : Fin n → m.space} (hx : x ∈ U) :
    ∃ E : Finset Column, ∀ z : Fin n → m.space,
      (∀ j, ∀ t ∈ E, (z j).val t = (x j).val t) → z ∈ U := by
  classical
  obtain ⟨F, u, ha, hb⟩ := isOpen_pi_iff.mp hu x hx
  choose E hE using fun j : F ↦ cylinder (ha j j.property).1 (ha j j.property).2
  refine ⟨F.attach.biUnion E, fun z hz ↦ hb (show z ∈ (F : Set (Fin n)).pi u from ?_)⟩
  exact fun j hj ↦ hE ⟨j, hj⟩ (z j) fun t ht ↦
    hz j t (Finset.mem_biUnion.mpr ⟨⟨j, hj⟩, F.mem_attach _, ht⟩)

private theorem late [HereditarilyLindelofSpace (Fin n → m.space)]
    {x : I → Fin (n + 1) → m.space} (h : Separated x) {S : Set I} (hu : ¬ S.Countable)
    (b : I) : ∃ j ∈ S, b < j ∧ ∃ e : Fin (n + 1) → I, Injective e ∧
      (∀ k, b < e k) ∧ (fun k ↦ (x j k).val) = m.row ∘ e := by
  have hc := ((countable_Iic b).image m.row).preimage
    (f := fun z : m.space ↦ z.val) Subtype.val_injective
  obtain ⟨j, hj, hj'⟩ := not_subset.mp fun hsub ↦ hu
    (((countable_Iic b).union (h.countable_repetitions.union (h.countable_hits hc))).mono hsub)
  obtain ⟨hjb, hrem⟩ := not_or.mp hj'
  obtain ⟨hinj, hlate⟩ := not_or.mp hrem
  choose e he using fun k ↦ (x j k).property
  refine ⟨j, hj, lt_of_not_ge hjb, e, ?_, ?_, funext fun k ↦ (he k).symm⟩
  · intro k l hkl
    exact (not_not.mp hinj) (Subtype.ext
      ((he k).symm.trans ((congrArg m.row hkl).trans (he l))))
  exact fun k ↦ lt_of_not_ge fun hk ↦ hlate ⟨k, e k, hk, he k⟩

open OpenProblems.Solutions.MooreLSpace in
private theorem separated_of_failure {X : Type} [TopologicalSpace X]
    (h : ¬ HereditarilyLindelofSpace X) : ∃ x : I → X, Separated x := by
  obtain ⟨x, U, ho, hm, hs⟩ := exists_rightSeparated_of_not_hereditarilyLindelofSpace' h
  have he : Nonempty (I ≃o OmegaOne) := by
    unfold I OrdinalCombinatorics.OmegaOne RudinDowker.Index OmegaOne
    rw [Nat.cast_zero, zero_add]
    exact ⟨OrderIso.refl _⟩
  obtain ⟨e⟩ := he
  exact ⟨x ∘ e, U ∘ e, fun i ↦ ho (e i), fun i ↦ hm (e i),
    fun _ _ hlt ↦ hs _ _ (e.strictMono hlt)⟩

private theorem next_power (hp : Prepared m)
    [HereditarilyLindelofSpace (Fin n → m.space)] :
    HereditarilyLindelofSpace (Fin (n + 1) → m.space) := by
  classical
  by_contra h
  obtain ⟨x, hx⟩ := separated_of_failure h
  obtain ⟨U, ho, hm, hs⟩ := hx
  choose F hF using fun i ↦ support (ho i) (hm i)
  obtain ⟨T, _, hT, R, _, hR⟩ := Morita.exists_deltaSystem isRegular_aleph_one
    aleph0_lt_aleph_one (S := Set.univ) (by rw [mk_univ, mk_index]) F
  let φ : I → (Fin (n + 1) → ↥R → Bool) := fun i j r ↦ (x i j).val r
  obtain ⟨c, hc⟩ := Morita.exists_fiber_card_le isRegular_aleph_one hT φ
    ((lt_aleph0_of_finite _).trans aleph0_lt_aleph_one)
  let S := T ∩ φ ⁻¹' {c}
  have hu : ¬ S.Countable := fun hh ↦
    aleph0_lt_aleph_one.not_ge (hc.trans (le_aleph0_iff_set_countable.mpr hh))
  have hsep : Separated x := ⟨U, ho, hm, hs⟩
  obtain ⟨i, hi, j, hj, hij, he⟩ := earlier (E := fun i ↦ F i \ R)
    (S := S) (Y := fun i j ↦ (x i j).val) hp
    (fun _ hi _ hj ↦ hR hi.1 hj.1) (late hsep hu)
  refine hs _ _ hij (hF i (x j) ?_)
  intro k t ht
  by_cases h : t ∈ R
  · exact congrFun (congrFun (show φ j = φ i from Eq.trans hj.2 (Eq.symm hi.2)) k) ⟨t, h⟩
  exact he k t (Finset.mem_sdiff.mpr ⟨ht, h⟩)

/-- A prepared matrix has hereditarily Lindelöf finite powers. -/
theorem Prepared.powers (hp : Prepared m) (n : ℕ) :
    HereditarilyLindelofSpace (Fin n → m.space) := by
  induction n with
  | zero => infer_instance
  | succ n ih => exact next_power hp

end TopologyByExample.PowerRows
