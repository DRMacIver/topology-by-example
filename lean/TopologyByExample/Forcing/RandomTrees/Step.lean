/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.RandomTrees.Poset
import TopologyByExample.Forcing.PartitionForcing.Definability
import TopologyByExample.Forcing.TreePoset.Params

/-!
# Extending a condition inside given bounds

Let `K` be a countable elementary submodel which contains the set of conditions. Then `K` contains
the other sets from which the conditions are defined. For a finite set `F ∈ K` of good ideals let
`y` contain all members of the product ideal in `K` modulo finite sets. Each condition `(x, S)` in
`K` has an extension in `K` in a given dense set of `K` such that all new points over `F` belong
to `y`. For otherwise `x` would have room in the family of the sets which contain the part over `F`
of no such extension, and this family could be added as a promise.

This file was written by Claude (Anthropic's AI model) and Codex (OpenAI's AI model) working
under the direction of David R. MacIver.
-/

public noncomputable section

universe u

namespace TopologyByExample.Forcing.RandomTrees

open TransitiveModel PPointLimit TreePoset

variable {V : Set ZFSet.{u}} [TransitiveModel V] {θ K F I Y D x y z w S : ZFSet.{u}}

/-! ### Parameters -/

/-- The first and the second components of the promises of conditions. -/
@[expose] def Component (j : Bool) (P w : ZFSet.{u}) : Prop :=
  ∃ p ∈ P, ∃ x S, p = ZFSet.pair x S ∧ ∃ t ∈ S, ∃ F Y, t = ZFSet.pair F Y ∧ w ∈ cond j F Y

/-- The components are described by a bounded formula. -/
theorem pureDelta0_component (j : Bool) :
    PureDelta0 (fun ρ : ℕ → ZFSet.{u} ↦ Component j (ρ 1) (ρ 0)) := by
  refine (PureDelta0.bex 1 (.bex_pair 0 (.bex 0 (.bex_pair 0
    (.mem 6 (cond j 1 0)))))).of_iff fun ρ ↦ ?_
  cases j <;> exact Iff.rfl

private theorem component_mem (hK : Model V θ K) (hP : idealConds V ∈ K) (j : Bool) :
    ∃ A ∈ K, ∀ w, w ∈ A ↔ Component j (idealConds V) w := by
  let U (x : ZFSet.{u}) := ZFSet.sUnion x
  have hU {x} (hx : x ∈ K) : U x ∈ K := hK.sUnion_mem hx
  refine ⟨_, hK.sep (hU (hU (hU (hU (hU (hU hP)))))) (P := Component j (idealConds V))
    (pureDelta0_component j)
    [idealConds V] (by simpa using hP) fun _ _ ↦ Iff.rfl, fun w ↦ ?_⟩
  rw [ZFSet.mem_sep]
  refine ⟨fun h ↦ h.2, fun h ↦ ⟨?_, h⟩⟩
  obtain ⟨p, hp, x, S, rfl, t, ht, F, Y, rfl, hw⟩ := h
  have hr (a b : ZFSet.{u}) : ({a, b} : ZFSet.{u}) ∈ ZFSet.pair a b := by
    rw [ZFSet.pair]; exact ZFSet.mem_pair.mpr (.inr rfl)
  refine ZFSet.mem_sUnion.mpr ⟨cond j F Y, ZFSet.mem_sUnion.mpr ⟨_, ZFSet.mem_sUnion.mpr ⟨_,
    ZFSet.mem_sUnion.mpr ⟨S, ZFSet.mem_sUnion.mpr ⟨_, ZFSet.mem_sUnion.mpr ⟨_, hp, hr _ _⟩,
      ZFSet.mem_pair.mpr (.inr rfl)⟩, ht⟩, hr _ _⟩, ?_⟩, hw⟩
  cases j
  exacts [ZFSet.mem_pair.mpr (.inr rfl), ZFSet.mem_pair.mpr (.inl rfl)]

/-- The largest promise over `F` can be added to the weakest condition. -/
private theorem trivial_mem (hF : F ⊆ goods V) (hf : Set.Finite {I | I ∈ F}) :
    ZFSet.pair ∅ (insert (ZFSet.pair F (ctbl V (points V))) ∅) ∈ idealConds V := by
  refine insert_promise one_mem_idealConds (pair_mem_promises.mpr ⟨⟨hF, hf⟩,
    ctbl_mem points_mem, fun _ h ↦ h⟩) fun z hz ↦ ⟨z, ?_, fun b hb ↦
      (ZFSet.notMem_empty _ (ZFSet.mem_inter.mp hb).1).elim, .of_subset fun _ h ↦ h⟩
  obtain ⟨⟨hz, hzs, hzc⟩, -⟩ := (mem_prodIdeal (mem_of_finite hF hf)).mp hz
  refine (mem_ctbl points_mem).mpr ⟨hz, fun b hb ↦ ?_, hzc⟩
  obtain ⟨I, hI, a, ha, rfl⟩ := ZFSet.mem_prod.mp (hzs hb)
  exact ZFSet.pair_mem_prod.mpr ⟨hF hI, ha⟩

/-- The components of a promise of a condition. -/
theorem promise_of_mem (hp : ZFSet.pair x S ∈ idealConds V) (ht : ZFSet.pair F Y ∈ S) :
    (F ⊆ goods V ∧ Set.Finite {I | I ∈ F}) ∧ Y ∈ V ∧ Y ⊆ ctbl V (points V) :=
  pair_mem_promises.mp ((mem_idealConds.mp hp).2.1.2.1 ht)

/-- The good ideals are the coordinates of the promises of conditions. -/
theorem mem_goods_iff : I ∈ goods V ↔ Component true (idealConds V) I := by
  constructor
  · intro hI
    have hs : ({I} : ZFSet.{u}) ⊆ goods V := fun J hJ ↦ ZFSet.mem_singleton.mp hJ ▸ hI
    exact ⟨_, trivial_mem hs (by simp), _, _, rfl, _, ZFSet.mem_insert _ _, _, _, rfl,
      ZFSet.mem_singleton.mpr rfl⟩
  · rintro ⟨p, hp, x, S, rfl, t, ht, F, Y, rfl, hI⟩
    exact (promise_of_mem hp ht).1.1 hI

/-- A submodel containing the poset contains the set of good ideals. -/
theorem model_goods_mem (hK : Model V θ K) (hP : idealConds V ∈ K) : goods V ∈ K := by
  obtain ⟨A, hA, h⟩ := component_mem hK hP true
  convert hA
  ext I
  rw [h, mem_goods_iff]

/-- A submodel containing the poset contains the set of countable sets of points. -/
theorem model_ctbl_mem (hK : Model V θ K) (hP : idealConds V ∈ K) : ctbl V (points V) ∈ K := by
  obtain ⟨A, hA, h⟩ := component_mem hK hP false
  convert hA
  ext z
  rw [h]
  constructor
  · intro hz
    exact ⟨_, trivial_mem (F := ∅) (ZFSet.empty_subset _) (by simp), _, _, rfl, _,
      ZFSet.mem_insert _ _, _, _, rfl, hz⟩
  · rintro ⟨p, hp, x, S, rfl, t, ht, F, Y, rfl, hI⟩
    exact (promise_of_mem hp ht).2.2 hI

/-- A submodel containing the poset contains the product of each finite set of good ideals. -/
theorem model_prodIdeal_mem (hK : Model V θ K) (hP : idealConds V ∈ K) (hF : F ⊆ goods V)
    (hf : Set.Finite {I | I ∈ F}) (hFK : F ∈ K) : prodIdeal V F ∈ K := by
  have hFV := mem_of_finite hF hf
  have hR : PureDelta0 (fun ρ : ℕ → ZFSet.{u} ↦ (∀ b ∈ ρ 0, ∃ I ∈ ρ 1, ∃ a ∈ ρ 2,
      b = ZFSet.pair I a) ∧ ∀ I ∈ ρ 1, ∃ s ∈ I, ∀ a ∈ ρ 2, ZFSet.pair I a ∈ ρ 0 → a ∈ s) :=
    (PureDelta0.ball 0 (.bex 2 (.bex 4 (.isPair 1 0 2)))).and
      (.ball 1 (.bex 0 (.ball 4 ((PureDelta0.pair_mem 2 0 3).imp (.mem 0 1)))))
  convert hK.sep (model_ctbl_mem hK hP) hR [F, aleph1In V] (by simp [hFK, hK.aleph1 hP])
    (fun _ _ ↦ Iff.rfl) using 1
  ext z
  rw [mem_prodIdeal hFV, ZFSet.mem_sep, mem_ctbl points_mem]
  constructor
  · rintro ⟨⟨hz, hs, hc⟩, h⟩
    refine ⟨⟨hz, fun b hb ↦ ?_, hc⟩, fun b hb ↦ ZFSet.mem_prod.mp (hs hb), h⟩
    obtain ⟨I, hI, a, ha, rfl⟩ := ZFSet.mem_prod.mp (hs hb)
    exact ZFSet.pair_mem_prod.mpr ⟨hF hI, ha⟩
  · rintro ⟨⟨hz, -, hc⟩, hs, h⟩
    exact ⟨⟨hz, fun b hb ↦ ZFSet.mem_prod.mpr (hs b hb), hc⟩, h⟩

/-! ### The extension -/

/-- To find an extension in `D` inside the submodel, it is enough to have an extension in
`D` respecting any one additional promise on `F`. -/
theorem exists_step_of_room (hK : Model V θ K) (hP : idealConds V ∈ K)
    (hp : ZFSet.pair x S ∈ idealConds V) (hpK : ZFSet.pair x S ∈ K) (hD : D ∈ K)
    (hd : ∀ Y, ZFSet.pair F Y ∈ promises V → Holds V x F Y →
      ∃ x' S', ZFSet.pair x' S' ∈ D ∧ CondLe (ZFSet.pair x' S') (ZFSet.pair x S) ∧
        Holds V x' F Y) (hF : F ⊆ goods V)
    (hf : Set.Finite {I | I ∈ F}) (hFK : F ∈ K) (hb : ∀ z ∈ prodIdeal V F, z ∈ K → Almost z y) :
    ∃ x' S', ZFSet.pair x' S' ∈ D ∧ ZFSet.pair x' S' ∈ K ∧
      CondLe (ZFSet.pair x' S') (ZFSet.pair x S) ∧ ∀ I ∈ F, ∀ a ∈ aleph1In V,
        ZFSet.pair I a ∈ x' → ZFSet.pair I a ∈ x ∨ ZFSet.pair I a ∈ y := by
  by_contra hno
  have hFV := mem_of_finite hF hf
  have h1K := hK.aleph1 hP
  have hI := directed_of_goods hF hf
  have hIK := model_prodIdeal_mem hK hP hF hf hFK
  have hXK := Model.prod_mem hK hFK h1K
  obtain ⟨⟨hx, -, hxc⟩, -, hfit, -⟩ := mem_idealConds.mp hp
  set x₀ := x ∩ ZFSet.prod F (aleph1In V) with hx₀
  have hx₀K : x₀ ∈ K := by
    convert hK.sep (hK.unpair hpK).1 (P := (· ∈ ZFSet.prod F (aleph1In V))) (PureDelta0.mem 0 1)
      [ZFSet.prod F (aleph1In V)] (by simpa using hXK) (fun _ _ ↦ Iff.rfl) using 1
    ext b
    rw [hx₀, ZFSet.mem_inter, ZFSet.mem_sep]
  have hx₀I : x₀ ∈ prodIdeal V F := inter_mem_prodIdeal hFV hx hxc fun I hI ↦ hfit I (hF hI)
  let B := ZFSet.sep (fun z ↦ ∃ q ∈ D, CondLe q (ZFSet.pair x S) ∧ ∃ x' S', q = ZFSet.pair x' S' ∧
    ∀ I ∈ F, ∀ a ∈ aleph1In V, ZFSet.pair I a ∈ x' → ZFSet.pair I a ∈ z) (ctbl V (points V))
  have hB : B ∈ K := by
    have hR : PureDelta0 (fun ρ : ℕ → ZFSet.{u} ↦ ∃ q ∈ ρ 1, CondLe q (ρ 2) ∧ ∃ x' S',
        q = ZFSet.pair x' S' ∧ ∀ I ∈ ρ 3, ∀ a ∈ ρ 4, ZFSet.pair I a ∈ x' →
          ZFSet.pair I a ∈ ρ 0) :=
      .bex 1 ((pureDelta0_condLe 0 3).and (.bex_pair 0 (.ball 6 (.ball 8
        ((PureDelta0.pair_mem 1 0 3).imp (.pair_mem 1 0 5))))))
    exact hK.sep (model_ctbl_mem hK hP) hR [D, ZFSet.pair x S, F, aleph1In V]
      (by simp [hD, hpK, hFK, h1K]) fun _ _ ↦ Iff.rfl
  have hroom := hI.room_of_notMem hK hIK (model_finSubsets_mem hK hXK) hB hx₀K hx₀I hb
    fun z _ hzK _ hzy hzB ↦ hno <| by
      have hR : PureDelta0 (fun ρ : ℕ → ZFSet.{u} ↦ CondLe (ρ 0) (ρ 1) ∧ ∃ x' S',
          ρ 0 = ZFSet.pair x' S' ∧ ∀ I ∈ ρ 2, ∀ a ∈ ρ 3, ZFSet.pair I a ∈ x' →
            ZFSet.pair I a ∈ ρ 4) :=
        (pureDelta0_condLe 0 1).and (.bex_pair 0 (.ball 4 (.ball 6
          ((PureDelta0.pair_mem 1 0 3).imp (.pair_mem 1 0 8)))))
      obtain ⟨_, hqK, hqD, hqp, x', S', rfl, h⟩ := hK.witness hD hR
        [ZFSet.pair x S, F, aleph1In V, z] (by simp [hpK, hFK, h1K, hzK]) (fun _ _ ↦ Iff.rfl)
          (ZFSet.mem_sep.mp hzB).2
      exact ⟨x', S', hqD, hqK, hqp, fun I hI a ha hm ↦ (ZFSet.mem_union.mp
        (hzy (h I hI a ha hm))).imp_left fun h ↦ (ZFSet.mem_inter.mp h).1⟩
  set Y := ZFSet.sep (fun z ↦ x₀ ⊆ z ∧ z ∉ B) (prodIdeal V F) with hY
  have hYC : Y ⊆ ctbl V (points V) := fun z hz ↦ by
    obtain ⟨⟨hz, hs, hc⟩, -⟩ := (mem_prodIdeal hFV).mp (ZFSet.mem_sep.mp hz).1
    refine (mem_ctbl points_mem).mpr ⟨hz, fun b hb ↦ ?_, hc⟩
    obtain ⟨I, hI, a, ha, rfl⟩ := ZFSet.mem_prod.mp (hs hb)
    exact ZFSet.pair_mem_prod.mpr ⟨hF hI, ha⟩
  have hYV : Y ∈ V := by
    have hBV := hK.trans hB
    have hxV := hK.trans hx₀K
    exact sep_mem_of_definable (P := fun z ↦ x₀ ⊆ z ∧ z ∉ B) (by zfdef) hI.mem
  obtain ⟨x', S', hqD, hqp, hholds⟩ := hd Y (pair_mem_promises.mpr ⟨⟨hF, hf⟩, hYV, hYC⟩)
    hroom
  obtain ⟨z, hz, hxz, -⟩ := hholds ∅ hI.empty_mem
  exact (ZFSet.mem_sep.mp hz).2.2 (ZFSet.mem_sep.mpr ⟨hYC hz, _, hqD, hqp, x', S', rfl,
    fun I hI a ha hm ↦ hxz (ZFSet.mem_inter.mpr ⟨hm, ZFSet.pair_mem_prod.mpr ⟨hI, ha⟩⟩)⟩)

/-- **The main lemma.** A dense set of the submodel is met below a given condition by a condition
of the submodel whose new points over `F` belong to `y`. -/
theorem exists_step (hK : Model V θ K) (hP : idealConds V ∈ K)
    (hp : ZFSet.pair x S ∈ idealConds V) (hpK : ZFSet.pair x S ∈ K) (hD : D ∈ K)
    (hd : (idealPoset V).IsDense D) (hF : F ⊆ goods V)
    (hf : Set.Finite {I | I ∈ F}) (hFK : F ∈ K) (hb : ∀ z ∈ prodIdeal V F, z ∈ K → Almost z y) :
    ∃ x' S', ZFSet.pair x' S' ∈ D ∧ ZFSet.pair x' S' ∈ K ∧
      CondLe (ZFSet.pair x' S') (ZFSet.pair x S) ∧ ∀ I ∈ F, ∀ a ∈ aleph1In V,
        ZFSet.pair I a ∈ x' → ZFSet.pair I a ∈ x ∨ ZFSet.pair I a ∈ y := by
  refine exists_step_of_room hK hP hp hpK hD (fun Y ht hroom ↦ ?_) hF hf hFK hb
  have hp' := insert_promise hp ht hroom
  obtain ⟨q, hqD, hqp⟩ := hd _ hp'
  obtain ⟨hq, -, hqp⟩ := idealPoset_le_iff.mp hqp
  obtain ⟨x', S', rfl⟩ := exists_of_mem_idealConds hq
  obtain ⟨hxx, hSS⟩ := condLe_pair.mp hqp
  exact ⟨_, _, hqD, condLe_pair.mpr ⟨hxx, fun _ h ↦ hSS (ZFSet.mem_insert_of_mem _ h)⟩,
    (mem_idealConds.mp hq).2.2.2 F Y (hSS (ZFSet.mem_insert _ _))⟩

end TopologyByExample.Forcing.RandomTrees
