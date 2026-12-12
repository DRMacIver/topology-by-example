/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.LocalOrder
public import TopologyByExample.Spaces.DeletedTychonoffPlank
public import TopologyByExample.Spaces.DeletedDieudonnePlank
public import TopologyByExample.Spaces.MysiorPlane

/-!
# Orderable neighbourhoods on deleted planks and the Mysior plane

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

open Set Filter Topology TopologicalSpace

namespace TopologyByExample.LocalMore

open _root_.OnePoint

private theorem row {X : Type} [TopologicalSpace X] (p : X) (n : ℕ) :
    IsOpenEmbedding (fun x : X ↦ (⟨(x, n), by simp⟩ :
      ↥({(p, ∞)}ᶜ : Set (X × OnePoint ℕ)))) := by
  let f : X → ↥({(p, ∞)}ᶜ : Set (X × OnePoint ℕ)) := fun x ↦ ⟨(x, n), by simp⟩
  change IsOpenEmbedding f
  refine ⟨IsEmbedding.of_comp ((continuous_id.prodMk continuous_const).subtype_mk _)
    (continuous_fst.comp continuous_subtypeVal) IsEmbedding.id, ?_⟩
  have hr : range f = {d | d.val.2 = (n : OnePoint ℕ)} := by
    ext ⟨⟨z, k⟩, hp⟩
    constructor
    · rintro ⟨w, hw⟩
      cases hw
      rfl
    · rintro rfl
      exact ⟨z, rfl⟩
  rw [hr]
  exact (FortSpaces.isOpen_singleton_coe n).preimage (continuous_snd.comp continuous_subtypeVal)

private instance : Countable (OnePoint ℕ) := inferInstanceAs (Countable (Option ℕ))

private instance : FirstCountableTopology (OnePoint ℕ) := by
  refine ⟨fun y ↦ ?_⟩
  cases y with
  | coe n =>
    rw [(isOpen_singleton_iff_nhds_eq_pure _).mp (FortSpaces.isOpen_singleton_coe n)]
    infer_instance
  | infty =>
    rw [OnePoint.nhds_infty_eq, coclosedCompact_eq_cocompact, cocompact_eq_cofinite]
    infer_instance

open DeletedTychonoffPlank in
/-- Finite rows are orderable. Off the last column, countable metrizable
neighbourhoods suffice. -/
theorem tych : LocallyOrderableSpace DeletedTychonoffPlank := by
  constructor
  rintro ⟨⟨x, y⟩, hp⟩
  cases y with
  | coe n =>
    have := LocallyOrderableSpace.of_orderable OmegaOnePlusOne.linearlyOrderable
    exact LocallyOrderableSpace.image (row ∞ n) x
  | infty =>
    cases x with
    | infty => exact (hp rfl).elim
    | coe a =>
      have : LocallyCountableSpace OmegaOne := OmegaOne.locallyCountable
      have : LocallyCountableSpace (OnePoint ℕ) := LocallyCountableSpace.of_countable
      have : LocallyCountableSpace (OmegaOne × OnePoint ℕ) := LocallyCountableSpace.prod
      have : LocallyMetrizableSpace (OmegaOne × OnePoint ℕ) :=
        LocallyMetrizableSpace.of_locally_countable
      have : LocallyOrderableSpace (OmegaOne × OnePoint ℕ) :=
        LocallyOrderableSpace.of_countable_metrizable
      have he : IsOpenEmbedding (fun p : OmegaOne × OnePoint ℕ ↦ mkCoe p.1 p.2) :=
        IsOpenEmbedding.of_comp _ isOpen_compl_singleton.isOpenEmbedding_subtypeVal
          (OnePoint.isOpenEmbedding_coe.prodMap IsOpenEmbedding.id)
      exact LocallyOrderableSpace.image he (a, ∞)

open Prod.Lex Cardinal

private theorem final_blocks {I X : Type} [LinearOrder I] [Nonempty I] [TopologicalSpace X]
    (p : X) (g : I × ℤ → X) (hi : Function.Injective g) (hp : ∀ a, g a ≠ p)
    (hr : ∀ x, x = p ∨ ∃ a, g a = x) (ho : ∀ a, IsOpen {g a})
    (h₁ : ∀ i : I, ∀ᶠ x in 𝓝 p, ∀ a, g a = x → i < a.1)
    (h₂ : ∀ U ∈ 𝓝 p, ∃ i : I, ∀ a, i ≤ a.1 → g a ∈ U) :
    ∃ o : LinearOrder X, @OrderTopology X _ o.toPreorder := by
  let A := WithTop (I ×ₗ ℤ)
  let : TopologicalSpace A := Preorder.topology A
  have : OrderTopology A := ⟨rfl⟩
  let f : A → X := WithTop.recTopCoe p (fun x ↦ g (ofLex x))
  have hf : Function.Bijective f := by
    constructor
    · intro a b
      induction a using WithTop.recTopCoe <;> induction b using WithTop.recTopCoe
      · exact fun _ ↦ rfl
      · exact fun h ↦ (hp _ h.symm).elim
      · exact fun h ↦ (hp _ h).elim
      · exact fun h ↦ congrArg WithTop.some (ofLex.injective (hi h))
    · intro x
      rcases hr x with rfl | ⟨a, rfl⟩
      · exact ⟨⊤, rfl⟩
      · exact ⟨↑(toLex a), rfl⟩
  have he (a : A) : map f (𝓝 a) = 𝓝 (f a) := by
    induction a using WithTop.recTopCoe with
    | top =>
      change map f (𝓝 (⊤ : A)) = 𝓝 p
      refine le_antisymm ?_ ?_
      · intro U hu
        obtain ⟨i, h⟩ := h₂ U hu
        apply mem_map.mpr
        refine mem_of_superset (Ioi_mem_nhds (WithTop.coe_lt_top (toLex (i, (0 : ℤ))))) ?_
        intro b hb
        induction b using WithTop.recTopCoe with
        | top => exact show p ∈ U from mem_of_mem_nhds hu
        | coe b =>
          obtain ⟨⟨j, z⟩, rfl⟩ := toLex.surjective b
          apply h (j, z)
          rcases toLex_lt_toLex.mp (WithTop.coe_lt_coe.mp hb) with h | ⟨h, -⟩
          · exact h.le
          · exact le_of_eq h
      · intro U hu
        obtain ⟨b, hb, hs⟩ := nhds_top_basis.mem_iff.mp (mem_map.mp hu)
        obtain ⟨b, rfl⟩ := WithTop.ne_top_iff_exists.mp hb.ne
        obtain ⟨⟨j, z⟩, rfl⟩ := toLex.surjective b
        filter_upwards [h₁ j] with x hx
        rcases hr x with rfl | ⟨a, rfl⟩
        · exact hs hb
        · exact hs (show (↑(toLex a) : A) ∈ Ioi (↑(toLex (j, z)) : A) from
            WithTop.coe_lt_coe.mpr (toLex_lt_toLex.mpr (.inl (hx a rfl))))
    | coe a =>
      obtain ⟨⟨i, z⟩, rfl⟩ := toLex.surjective a
      have hs : IsOpen ({↑(toLex (i, z))} : Set A) := by
        suffices ({↑(toLex (i, z))} : Set A) = Ioo (↑(toLex (i, z-1))) (↑(toLex (i, z+1))) by
          rw [this]
          exact isOpen_Ioo
        change ({↑(toLex (i,z))} : Set (WithTop (I ×ₗ ℤ))) =
          Ioo (↑(toLex (i,z-1))) (↑(toLex (i,z+1)))
        ext b
        induction b using WithTop.recTopCoe with
        | top => simp
        | coe b =>
          obtain ⟨⟨j, t⟩, rfl⟩ := toLex.surjective b
          simp only [mem_singleton_iff, WithTop.coe_eq_coe, toLex.injective.eq_iff,
            Prod.mk.injEq, mem_Ioo, WithTop.coe_lt_coe, toLex_lt_toLex]
          rcases lt_trichotomy i j with h | rfl | h
          · simp [h.ne, h.ne', h.not_gt]
          · simp only [lt_self_iff_false, true_and, false_or]
            omega
          · simp [h.ne, h.ne', h.not_gt]
      rw [(isOpen_singleton_iff_nhds_eq_pure _).mp hs, map_pure]
      exact ((isOpen_singleton_iff_nhds_eq_pure _).mp (ho (i, z))).symm
  let e := (Equiv.ofBijective f hf).toHomeomorphOfContinuousOpen
    (continuous_iff_continuousAt.mpr fun a ↦ (he a).le)
    (isOpenMap_iff_nhds_le.mpr fun a ↦ (he a).ge)
  exact (Homeomorph.linearlyOrderable_iff e).mp ⟨inferInstance, inferInstance⟩

private theorem fort_order : LocallyOrderableSpace (Fortissimo OmegaOne) := by
  have hcard : #(OmegaOne × ℤ) = #OmegaOne := by
    rw [mk_prod, mk_int, lift_id, lift_id, mul_aleph0_eq (aleph0_le_mk OmegaOne)]
  obtain ⟨e⟩ := Cardinal.eq.mp hcard
  apply LocallyOrderableSpace.of_orderable
  refine final_blocks Fortissimo.point (fun a ↦ Fortissimo.some (e a))
    (Fortissimo.some_injective.comp e.injective) (fun a ↦ by simp)
    ?_ (fun a ↦ Fortissimo.isOpen_singleton_some _) ?_ ?_
  · intro x
    cases x with
    | point => exact .inl rfl
    | coe x => exact .inr ⟨e.symm x, by simp⟩
  · intro i
    apply Fortissimo.mem_nhds_point_iff.mpr
    refine ⟨fun a h ↦ (by cases h), ?_⟩
    apply (((OmegaOne.countable_Iic i).prod (countable_univ (α := ℤ))).image e).mono
    intro x hx
    change ¬∀ a, Fortissimo.some (e a) = Fortissimo.some x → i < a.1 at hx
    push Not at hx
    obtain ⟨a, ha, h⟩ := hx
    exact ⟨a, ⟨h, trivial⟩, Fortissimo.some_injective ha⟩
  · intro U hu
    obtain ⟨-, hc⟩ := Fortissimo.mem_nhds_point_iff.mp hu
    obtain ⟨b, hb⟩ := OmegaOne.bddAbove_of_countable (hc.image (Prod.fst ∘ e.symm))
    refine ⟨Order.succ b, fun a ha ↦ by_contra fun h ↦ ?_⟩
    exact (Order.lt_succ b).not_ge (ha.trans (hb ⟨e a, h, by simp⟩))

open DeletedDieudonnePlank in
/-- Each finite row is an orderable fortissimo space and each ordinary
column a convergent sequence with its limit. -/
theorem dieudonne : LocallyOrderableSpace DeletedDieudonnePlank := by
  constructor
  rintro ⟨⟨x, y⟩, hp⟩
  cases y with
  | coe n =>
    have := fort_order
    exact LocallyOrderableSpace.image (row Fortissimo.point n) x
  | infty =>
    cases x with
    | point => exact (hp rfl).elim
    | coe a =>
      have : LocallyCountableSpace (OnePoint ℕ) := LocallyCountableSpace.of_countable
      have : LocallyMetrizableSpace (OnePoint ℕ) := LocallyMetrizableSpace.of_locally_countable
      have : LocallyOrderableSpace (OnePoint ℕ) := LocallyOrderableSpace.of_countable_metrizable
      have he : IsOpenEmbedding (mkSome a) := by
        refine ⟨IsEmbedding.of_comp (continuous_mkSome a)
          (continuous_snd.comp continuous_subtypeVal) IsEmbedding.id, ?_⟩
        have hr : range (mkSome a) = {d : DeletedDieudonnePlank | d.val.1 = a} := by
          ext ⟨⟨z, k⟩, hp⟩
          constructor
          · rintro ⟨w, hw⟩
            cases hw
            rfl
          · rintro rfl
            exact ⟨k, rfl⟩
        rw [hr]
        exact (Fortissimo.isOpen_singleton_some a).preimage
          (continuous_fst.comp continuous_subtypeVal)
      exact LocallyOrderableSpace.image he ∞


open MysiorPlane in
/-- Order successive shells of a basic neighbourhood in discrete blocks. -/
theorem mysior : LocallyOrderableSpace MysiorPlane := by
  classical
  constructor
  intro y
  by_cases hy : vertical y = 0
  swap
  · refine ⟨{y}, (MysiorPlane.isOpen_singleton hy).mem_nhds rfl, ?_⟩
    have : DiscreteTopology (↥({y} : Set MysiorPlane)) := inferInstance
    exact PolishSpaces.discrete_countable_linearlyOrderable
  obtain ⟨x, rfl⟩ : ∃ x, y = axis x := ⟨_, eq_axis_of_vertical_eq_zero hy⟩
  let r (n : ℕ) : ℝ := 1 / (n + 1 : ℝ)
  have hr (n) : 0 < r n := by unfold r; positivity
  have hd : StrictAnti r := by
    intro i j hij
    exact one_div_lt_one_div_of_lt (by positivity) (by exact_mod_cast Nat.succ_lt_succ hij)
  let X := ↥(basic x (r 0))
  let p : X := ⟨axis x, axis_mem_basic _ (hr _)⟩
  let W (n : ℕ) : Set X := Subtype.val ⁻¹' basic x (r n)
  have hw : Antitone W := fun _ _ h ↦ preimage_mono (basic_mono x (hd.antitone h))
  have hb (U : Set X) (hu : U ∈ 𝓝 p) : ∃ n, W n ⊆ U := by
    rw [nhds_subtype_eq_comap] at hu
    obtain ⟨V, hv, h⟩ := mem_comap.mp hu
    obtain ⟨ε, hε, he⟩ := (hasBasis_axis x).mem_iff.mp hv
    obtain ⟨n, hn⟩ := exists_nat_one_div_lt hε
    exact ⟨n, (preimage_mono ((basic_mono x hn.le).trans he)).trans h⟩
  let S (n : ℕ) : Set X := W n \ W (n+1)
  have hn {n} (z : S n) : z.val ≠ p := fun he ↦
    z.property.2 (he.symm ▸ (show p ∈ W (n+1) from axis_mem_basic x (hr _)))
  have he (n) : Nonempty ((ℝ × ℤ) ≃ S n) := by
    apply Cardinal.eq.mp
    rw [mk_prod, lift_id, lift_id, mk_int, mul_aleph0_eq (aleph0_le_mk ℝ), mk_real]
    refine le_antisymm ?_ ((mk_set_le _).trans ((mk_set_le _).trans_eq
      (show #MysiorPlane = 𝔠 from cardinality_continuum)))
    rw [← mk_Ioo_real (hd (Nat.lt_succ_self n))]
    let f (t : Ioo (r (n+1)) (r n)) : S n := by
      have ht := (hr _).trans t.property.1
      have h : point x t ∈ basic x (r n) :=
        .inl ⟨rfl, (abs_of_pos ht).trans_lt t.property.2⟩
      refine ⟨⟨_, basic_mono x (hd.antitone (Nat.zero_le _)) h⟩, h, fun h' ↦ ?_⟩
      exact t.property.1.not_ge ((le_abs_self _).trans
        (abs_vertical_lt_of_mem_basic h').le)
    exact mk_le_of_injective (f := f) fun a b h ↦ Subtype.ext
      (congrArg (fun t : S n ↦ vertical t.val.val) h)
  let e := fun n ↦ Classical.choice (he n)
  let g (a : (ℕ ×ₗ ℝ) × ℤ) : X := (e (ofLex a.1).1 ((ofLex a.1).2, a.2)).val
  have hg (a) : g a ∈ S (ofLex a.1).1 := (e _ _).property
  refine ⟨_, (isOpen_basic x (hr 0)).mem_nhds (axis_mem_basic _ (hr _)),
    final_blocks p g ?_ (fun a ↦ hn (e _ _)) ?_ ?_ ?_ ?_⟩
  · rintro ⟨a, t⟩ ⟨b, u⟩ h
    obtain ⟨⟨i, k⟩, rfl⟩ := toLex.surjective a
    obtain ⟨⟨j, l⟩, rfl⟩ := toLex.surjective b
    rcases lt_trichotomy i j with hij | rfl | hji
    · exact ((hg (toLex (i, k), t)).2 (hw hij (h.symm ▸ (hg (toLex (j, l), u)).1))).elim
    · obtain ⟨rfl, rfl⟩ := Prod.mk.inj ((e i).injective
        (show e i (k, t) = e i (l, u) from Subtype.ext h))
      rfl
    · exact ((hg (toLex (j, l), u)).2 (hw hji (h ▸ (hg (toLex (i, k), t)).1))).elim
  · intro z
    by_cases h : z = p
    · exact .inl h
    obtain ⟨n, hn'⟩ := hb {z}ᶜ (isOpen_compl_singleton.mem_nhds (Ne.symm h))
    have hex : ∃ m, z ∉ W (m+1) := ⟨n, fun hh ↦ hn' (hw (Nat.le_succ _) hh) rfl⟩
    have hz : z ∈ W (Nat.find hex) := by
      cases heq : Nat.find hex with
      | zero => exact z.property
      | succ m => exact not_not.mp (Nat.find_min hex (show m < Nat.find hex by omega))
    obtain ⟨⟨a, b⟩, ha⟩ := (e _).surjective ⟨z, hz, Nat.find_spec hex⟩
    exact .inr ⟨(toLex (Nat.find hex, a), b), congrArg Subtype.val ha⟩
  · intro a
    have h : vertical (g a).val ≠ 0 := by
      intro h'
      have hy' := eq_axis_of_vertical_eq_zero h'
      have hx := (axis_mem_basic_iff (hr 0)).mp (hy' ▸ (g a).property :
        axis (horizontal (g a).val) ∈ basic x (r 0))
      exact hn (e _ _) (Subtype.ext (hy'.trans (congrArg axis hx)))
    rw [show ({g a} : Set X) = Subtype.val ⁻¹' {(g a).val} by
      ext z; exact Subtype.ext_iff]
    exact (MysiorPlane.isOpen_singleton h).preimage
      (continuous_subtypeVal (p := (· ∈ basic x (r 0))))
  · intro i
    obtain ⟨⟨n, t⟩, rfl⟩ := toLex.surjective i
    have hw' : W (n+1) ∈ 𝓝 p := ((isOpen_basic _ (hr _)).preimage
      continuous_subtypeVal).mem_nhds (axis_mem_basic _ (hr _))
    filter_upwards [hw'] with z hz a ha
    obtain ⟨⟨m, u⟩, h⟩ := toLex.surjective a.1
    have hlt : n < (ofLex a.1).1 := by
      by_contra! hh
      exact (hg a).2 (hw (Nat.succ_le_succ hh) (ha.symm ▸ hz))
    rw [← h] at hlt ⊢
    exact toLex_lt_toLex.mpr (.inl hlt)
  · intro U hu
    obtain ⟨n, h⟩ := hb U hu
    refine ⟨toLex (n, 0), fun a ha ↦ h (hw ?_ (hg a).1)⟩
    obtain ⟨⟨m, u⟩, hm⟩ := toLex.surjective a.1
    rw [← hm] at ha ⊢
    exact le_of_not_gt fun h' ↦ ha.not_gt (toLex_lt_toLex.mpr (.inl h'))

end TopologyByExample.LocalMore
