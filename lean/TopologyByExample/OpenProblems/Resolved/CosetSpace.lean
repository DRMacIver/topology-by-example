/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import Mathlib.Topology.Algebra.Group.Basic
public import Mathlib.Topology.Metrizable.Basic
import Mathlib.Tactic.Group
import Mathlib.Topology.Metrizable.Uniformity

/-!
# Coset spaces of compact subgroups

Let `H` be a compact subgroup of a topological group `G`, and let `q : G → Q` be the quotient map
to the space of left cosets. If `Q` is a `T₀` space that is first countable at the point `q 1`, then
`Q` is metrizable. For a subset of `Q` that is the image of a subgroup of `G`, every local
`π`-base at `q 1` gives a local base of the same cardinality.

This file was written by Claude Opus 5.6 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

@[expose] public section

open Set Topology Filter TopologicalSpace
open scoped Pointwise Uniformity

namespace TopologyByExample.OpenProblems.Resolved.CompactCosets

variable {G Q : Type*} [Group G] [TopologicalSpace G] [IsTopologicalGroup G] {H : Subgroup G}
  [TopologicalSpace Q] {q : G → Q}

theorem exists_small (hH : IsCompact (H : Set G)) {W : Set G} (hW : IsOpen W)
    (hHW : (H : Set G) ⊆ W) : ∃ V : Set G, IsOpen V ∧ 1 ∈ V ∧ (∀ v ∈ V, v⁻¹ ∈ V) ∧
      ∀ v ∈ V, ∀ w ∈ V, ∀ h ∈ H, ∀ k ∈ H, h * v * k * w ∈ W := by
  have h1 : ∀ᶠ p : G × G in 𝓝 (1, 1), ∀ k ∈ (H : Set G) ×ˢ (H : Set G),
      k.1 * p.1 * k.2 * p.2 ∈ W := by
    refine (hH.prod hH).eventually_forall_of_forall_eventually
      (P := fun (p k : G × G) ↦ k.1 * p.1 * k.2 * p.2 ∈ W) fun k hk ↦ ?_
    have : Continuous fun z : (G × G) × (G × G) ↦ z.2.1 * z.1.1 * z.2.2 * z.1.2 := by fun_prop
    refine this.continuousAt.preimage_mem_nhds (hW.mem_nhds (hHW ?_))
    simpa using H.mul_mem hk.1 hk.2
  rw [nhds_prod_eq, eventually_prod_iff] at h1
  obtain ⟨p, hp, p', hp', h⟩ := h1
  obtain ⟨V, hV, hVo, hV1⟩ := mem_nhds_iff.1 (inter_mem hp hp')
  refine ⟨V ∩ V⁻¹, hVo.inter hVo.inv, ⟨hV1, by simpa using hV1⟩,
    fun v hv ↦ ⟨hv.2, by simpa using hv.1⟩, fun v hv w hw h' hh k hk ↦ ?_⟩
  exact h (hV hv.1).1 (hV hw.1).2 (h', k) ⟨hh, hk⟩

variable (hq : IsQuotientMap q) (hqH : ∀ g₁ g₂ : G, q g₁ = q g₂ ↔ g₁⁻¹ * g₂ ∈ H)

include hqH in
omit [TopologicalSpace G] [IsTopologicalGroup G] [TopologicalSpace Q] in
theorem q_mul (g : G) {h : G} (hh : h ∈ H) : q (g * h) = q g := by
  rw [eq_comm, hqH]
  simpa

include hq hqH in
theorem isOpenMap : IsOpenMap q := fun U hU ↦ by
  rw [← hq.isOpen_preimage]
  have : q ⁻¹' (q '' U) = ⋃ h : H, (fun g ↦ g * h.val) ⁻¹' U := by
    ext g
    simp only [mem_preimage, mem_image, mem_iUnion]
    constructor
    · rintro ⟨u, hu, hug⟩
      exact ⟨⟨g⁻¹ * u, (hqH g u).1 hug.symm⟩, by simpa⟩
    · rintro ⟨h, hu⟩
      exact ⟨_, hu, q_mul hqH g h.property⟩
  rw [this]
  exact isOpen_iUnion fun h ↦ hU.preimage (continuous_mul_const h.val)

include hq hqH in
/-- A `T₀` coset space of a compact subgroup is metrizable if it is first countable at one
point. -/
theorem metrizableSpace [T0Space Q] (hH : IsCompact (H : Set G))
    (h1 : (𝓝 (q 1)).IsCountablyGenerated) : MetrizableSpace Q := by
  have hopen := isOpenMap hq hqH
  -- the entourage of a neighbourhood
  let R (O : Set Q) : Set (Q × Q) := {p | ∃ x u, q u ∈ O ∧ p = (q x, q (x * u))}
  have hR : Monotone R := fun O O' h ↦ by
    rintro _ ⟨x, u, hu, rfl⟩
    exact ⟨x, u, h hu, rfl⟩
  have hmem {F : Set (Q × Q)} : F ∈ (𝓝 (q 1)).lift' R ↔ ∃ O ∈ 𝓝 (q 1), R O ⊆ F :=
    mem_lift'_sets hR
  have hsmall {W : Set G} (hW : IsOpen W) (hHW : (H : Set G) ⊆ W) : ∃ V : Set G, IsOpen V ∧ 1 ∈ V ∧
      (∀ v ∈ V, v⁻¹ ∈ V) ∧ ∀ v ∈ V, ∀ w ∈ V, ∀ h ∈ H, ∀ k ∈ H, h * v * k * w ∈ W :=
    exists_small hH hW hHW
  have hlift {V : Set G} {u : G} (hu : q u ∈ q '' V) : ∃ v ∈ V, ∃ h ∈ H, u = v * h := by
    obtain ⟨v, hv, hvu⟩ := hu
    exact ⟨v, hv, v⁻¹ * u, (hqH v u).1 hvu, by simp⟩
  have hO {O : Set Q} (hO : O ∈ 𝓝 (q 1)) : ∃ V : Set G, IsOpen V ∧ 1 ∈ V ∧ (∀ v ∈ V, v⁻¹ ∈ V) ∧
      ∀ v ∈ V, ∀ w ∈ V, ∀ h ∈ H, ∀ k ∈ H, q (h * v * k * w) ∈ O := by
    obtain ⟨O', hO', ho, h1⟩ := mem_nhds_iff.1 hO
    obtain ⟨V, hV, hV1, hVi, h⟩ := hsmall (ho.preimage hq.continuous) fun h hh ↦ by
      rw [mem_preimage, ← one_mul h, q_mul hqH 1 hh]
      exact h1
    exact ⟨V, hV, hV1, hVi, fun v hv w hw h' hh k hk ↦ hO' (h v hv w hw h' hh k hk)⟩
  let core : UniformSpace.Core Q :=
    { uniformity := (𝓝 (q 1)).lift' R
      refl := by
        rintro F hF
        obtain ⟨O, hO, hOF⟩ := hmem.1 hF
        rintro ⟨a, b⟩ hab
        obtain rfl : a = b := by simpa using hab
        obtain ⟨x, rfl⟩ := hq.surjective a
        exact hOF ⟨x, 1, mem_of_mem_nhds hO, by simp⟩
      symm := by
        intro F hF
        obtain ⟨O, hO', hOF⟩ := hmem.1 hF
        obtain ⟨V, hV, hV1, hVi, h⟩ := hO hO'
        refine mem_map.2 (hmem.2 ⟨_, (hopen V hV).mem_nhds (mem_image_of_mem q hV1), ?_⟩)
        rintro _ ⟨x, u, hu, rfl⟩
        obtain ⟨v, hv, k, hk, rfl⟩ := hlift hu
        refine hOF ⟨x * v, v⁻¹, ?_, ?_⟩
        · simpa using h v⁻¹ (hVi v hv) 1 hV1 1 H.one_mem 1 H.one_mem
        · rw [mul_inv_cancel_right, ← mul_assoc, q_mul hqH _ hk]
          rfl
      comp := by
        intro F hF
        obtain ⟨O, hO', hOF⟩ := hmem.1 hF
        obtain ⟨V, hV, hV1, hVi, h⟩ := hO hO'
        have h2 := hmem.2 ⟨_, (hopen V hV).mem_nhds (mem_image_of_mem q hV1), Subset.rfl⟩
        refine (mem_lift'_sets (monotone_id.relComp monotone_id)).2 ⟨_, h2, ?_⟩
        rintro ⟨a, c⟩ ⟨b, ⟨x, u, hu, hab⟩, ⟨y, w, hw, hbc⟩⟩
        obtain ⟨rfl, rfl⟩ := Prod.mk.inj hab
        obtain ⟨hb, rfl⟩ := Prod.mk.inj hbc
        obtain ⟨v, hv, k, hk, rfl⟩ := hlift hu
        obtain ⟨w, hw', l, hl, rfl⟩ := hlift hw
        have h3 := (hqH _ _).1 hb
        refine hOF ⟨x, v * (k * ((x * (v * k))⁻¹ * y)) * w, ?_, ?_⟩
        · simpa using h v hv w hw' 1 H.one_mem _ (H.mul_mem hk h3)
        · rw [← mul_assoc y, q_mul hqH _ hl]
          congr 2
          group }
  have hnhds (a : Q) : 𝓝 a = comap (Prod.mk a) core.uniformity := by
    obtain ⟨x, rfl⟩ := hq.surjective a
    ext N
    rw [mem_comap]
    constructor
    · intro hN
      obtain ⟨N', hN', hNo, hx⟩ := mem_nhds_iff.1 hN
      obtain ⟨V, hV, hV1, -, h⟩ := hsmall
        (hNo.preimage (hq.continuous.comp (continuous_const_mul x))) fun h hh ↦ by
          rw [mem_preimage, Function.comp_apply, q_mul hqH _ hh]
          exact hx
      refine ⟨_, hmem.2 ⟨_, (hopen V hV).mem_nhds (mem_image_of_mem q hV1), Subset.rfl⟩, ?_⟩
      rintro b ⟨y, w, hw, hb⟩
      obtain ⟨hy, rfl⟩ := Prod.mk.inj hb
      obtain ⟨v, hv, k, hk, rfl⟩ := hlift hw
      have h2 := h v hv 1 hV1 _ ((hqH _ _).1 hy) k hk
      rw [mem_preimage, Function.comp_apply] at h2
      refine hN' ?_
      convert h2 using 2
      group
    · rintro ⟨F, hF, hFN⟩
      obtain ⟨O, hO', hOF⟩ := hmem.1 hF
      obtain ⟨O', hO'', ho, h1⟩ := mem_nhds_iff.1 hO'
      have h2 : IsOpen ((fun g ↦ x⁻¹ * g) ⁻¹' (q ⁻¹' O')) :=
        (ho.preimage hq.continuous).preimage (continuous_const_mul _)
      refine mem_of_superset ((hopen _ h2).mem_nhds ⟨x, by simpa using h1, rfl⟩) ?_
      rintro _ ⟨g, hg, rfl⟩
      exact hFN (hOF ⟨x, x⁻¹ * g, hO'' hg, by simp⟩)
  let u : UniformSpace Q :=
    { core with
      toTopologicalSpace := ‹_›
      nhds_eq_comap_uniformity := hnhds }
  have h2 : (𝓤 Q).IsCountablyGenerated := by
    obtain ⟨O, hO⟩ := (𝓝 (q 1)).exists_antitone_basis
    have h3 : ((𝓝 (q 1)).lift' R).IsCountablyGenerated :=
      (hO.toHasBasis.lift' hR).isCountablyGenerated
    exact h3
  exact UniformSpace.metrizableSpace

include hq hqH in
/-- For the image of a subgroup, a local `π`-base at the point `q 1` gives a local base. -/
theorem exists_base_of_piBase {B J : Type*} [TopologicalSpace B] {e : Q → B} (he : IsEmbedding e)
    (hH : IsCompact (H : Set G)) (S : Subgroup G) (V : J → Set B) (hV : ∀ j, IsOpen (V j))
    (hne : ∀ j, (V j ∩ e '' (q '' S)).Nonempty)
    (hbase : ∀ W ∈ 𝓝 (e (q 1)), ∃ j, V j ∩ e '' (q '' S) ⊆ W) :
    ∃ O : J → Set B, (∀ j, O j ∈ 𝓝 (e (q 1))) ∧
      ∀ W ∈ 𝓝 (e (q 1)), ∃ j, O j ∩ e '' (q '' S) ⊆ W := by
  have hopen := isOpenMap hq hqH
  have h1 (j) : ∃ x ∈ S, e (q x) ∈ V j := by
    obtain ⟨_, h, _, ⟨x, hx, rfl⟩, rfl⟩ := hne j
    exact ⟨x, hx, h⟩
  choose x hxS hxV using h1
  let P (j : J) : Set G := {g | e (q (x j * g)) ∈ V j}
  have hP (j) : IsOpen (P j) := (hV j).preimage
    ((he.continuous.comp hq.continuous).comp (continuous_const_mul (x j)))
  -- the neighbourhoods in `B` with given traces
  have h2 {A : Set G} (hA : IsOpen A) (hA1 : 1 ∈ A) : ∃ O ∈ 𝓝 (e (q 1)), e ⁻¹' O ⊆ q '' A := by
    have := (hopen A hA).mem_nhds (mem_image_of_mem q hA1)
    rw [he.nhds_eq_comap] at this
    exact mem_comap.1 this
  choose O hO hOP using fun j ↦ h2 (hP j) (by simpa [P] using hxV j)
  refine ⟨O, hO, fun W hW ↦ ?_⟩
  obtain ⟨W', hW', hWo, h1⟩ := mem_nhds_iff.1 hW
  obtain ⟨U, hU, hU1, hUi, h⟩ := exists_small hH
    (hWo.preimage (he.continuous.comp hq.continuous)) fun h hh ↦ by
      rw [mem_preimage, Function.comp_apply, ← one_mul h, q_mul hqH 1 hh]
      exact h1
  obtain ⟨N, hN, hNU⟩ := h2 hU hU1
  obtain ⟨j, hj⟩ := hbase N hN
  have hlift {u : G} (hu : e (q u) ∈ V j) (huS : u ∈ S) : ∃ v ∈ U, ∃ h ∈ H, u = v * h := by
    obtain ⟨v, hv, hvu⟩ := hNU (hj ⟨hu, _, ⟨u, huS, rfl⟩, rfl⟩)
    exact ⟨v, hv, v⁻¹ * u, (hqH v u).1 hvu, by simp⟩
  refine ⟨j, ?_⟩
  rintro _ ⟨hy, _, ⟨y, hyS, rfl⟩, rfl⟩
  obtain ⟨p, hp, hpy⟩ := hOP j hy
  have hy' : e (q (x j * y)) ∈ V j := by
    have h3 : x j * y = x j * p * (p⁻¹ * y) := by group
    rw [h3, q_mul hqH _ ((hqH p y).1 hpy)]
    exact hp
  obtain ⟨v, hv, k, hk, hvk⟩ := hlift hy' (S.mul_mem (hxS j) hyS)
  obtain ⟨w, hw, l, hl, hwl⟩ := hlift (hxV j) (hxS j)
  have h4 := hW' (h w⁻¹ (hUi w hw) v hv l⁻¹ (H.inv_mem hl) 1 H.one_mem)
  have h5 : y = l⁻¹ * w⁻¹ * 1 * v * k := by
    have h6 : y = (x j)⁻¹ * (v * k) := by rw [← hvk, inv_mul_cancel_left]
    rw [h6, hwl]
    group
  rw [h5, q_mul hqH _ hk]
  exact h4

end TopologyByExample.OpenProblems.Resolved.CompactCosets
