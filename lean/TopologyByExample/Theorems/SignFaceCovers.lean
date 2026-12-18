/-
Copyright (c) 2026 Evgenii Pavlov and David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Evgenii Pavlov, David R. MacIver
-/
module

public import TopologyByExample.Theorems.FiniteHomotopyExamples
import all TopologyByExample.Theorems.FiniteHomotopyExamples
public import TopologyByExample.Theorems.FiniteT0
import TopologyByExample.Theorems.SingularHomologyMayerVietoris
import TopologyByExample.Theorems.TinyBundle041

/-!
# Coordinate covers of the face poset of the octahedron

The nonzero signs describe its nonempty faces. We apply Mayer–Vietoris
successively in the three coordinate directions, ending with an empty
intersection. Each patch contracts by comparable monotone maps.

The cap contraction and its coordinate variant use David R. MacIver's
`FiniteHomotopyExamples`. Written by Codex (OpenAI, GPT-6) under the
direction of Evgenii Pavlov (@ep599).
-/

public noncomputable section

open Set Topology TopologicalSpace

namespace TopologyByExample.SignTriples

open Sign

private theorem sign_separate (x y : Sign)
    (h : ∀ z, y ≤ z → ∃ w, x ≤ w ∧ z ≤ w) : x ≤ y := by
  rcases h y le_rfl with ⟨w, hx, hy⟩
  by_cases h0 : y = zero
  · subst y
    cases x with
    | zero => exact le_rfl
    | mark b =>
      obtain ⟨u, hu, hv⟩ := h (mark (!b)) (bottom _)
      have he := Sign.mark.inj ((persist hu (by simp)).trans (persist hv (by simp)).symm)
      cases b <;> contradiction
  rwa [persist hy h0]

/-- Distinct choices of a sign can be separated by incompatible extensions. -/
theorem sheet_semiregular : SemiregularSpace Sheet := by
  apply FiniteT0.semiregularSpace_iff_common_upper_bounds.mpr
  intro x y h
  refine ⟨sign_separate _ _ ?_, sign_separate _ _ ?_, sign_separate _ _ ?_⟩
  · intro z hz
    obtain ⟨w, hw, hw'⟩ := h ⟨(z, y.val.2), y.property.imp_left (stay hz)⟩
      ⟨hz, le_rfl⟩
    exact ⟨_, hw.1, hw'.1⟩
  · intro z hz
    obtain ⟨w, hw, hw'⟩ := h ⟨(y.val.1, z, y.val.2.2),
      y.property.imp_right (Or.imp_left (stay hz))⟩ ⟨le_rfl, hz, le_rfl⟩
    exact ⟨_, hw.2.1, hw'.2.1⟩
  · intro z hz
    obtain ⟨w, hw, hw'⟩ := h ⟨(y.val.1, y.val.2.1, z),
      y.property.imp_right (Or.imp_right (stay hz))⟩ ⟨le_rfl, le_rfl, hz⟩
    exact ⟨_, hw.2.2, hw'.2.2⟩

/-- For a cover by two contractible opens, torsion-freeness of the intersection
suffices. Degree one uses injectivity of the boundary rather than surjectivity. -/
theorem torsionFree_of_cover {X : Type} [TopologicalSpace X] {U V : Set X}
    (hu : IsOpen U) (hv : IsOpen V) (hc : U ∪ V = univ)
    (hU : ContractibleSpace U) (hV : ContractibleSpace V)
    (h : TorsionFreeHomologySpace (U ∩ V : Set X)) : TorsionFreeHomologySpace X := by
  refine ⟨fun n x k hk hx ↦ ?_⟩
  cases n with
  | zero =>
    let e := singularHomologyZeroEquivFinsupp ℤ X
    apply e.injective
    have hm : k • e x = 0 := by rw [← map_nsmul, hx, map_zero]
    rw [map_zero]
    ext i
    simpa [hk] using congrArg (fun v : ZerothHomotopy X →₀ ℤ ↦ v i) hm
  | succ n =>
    have hi : Function.Injective (mayerVietorisBoundary ℤ hu hv hc n) := by
      cases n with
      | zero => exact mayerVietoris_boundary_zero_injective_of_contractible_cover ℤ hu hv hc
      | succ m => exact (mayerVietorisIsoOfContractibleCover ℤ hu hv hc
          (show 1 ≤ m + 1 by omega)).injective
    apply hi
    rw [map_zero]
    exact h.out _ _ k hk (by rw [← map_nsmul, hx, map_zero])

private theorem band_mem (v : Band) : v.val.val.1 ≠ zero ∨ v.val.val.2.1 ≠ zero := by
  by_contra! hn
  have h0 : v.val.val.2.2 = mark false := by simpa [cap, hn.1, hn.2] using v.property.1
  have h1 : v.val.val.2.2 = mark true := by simpa [cap, hn.1, hn.2] using v.property.2
  exact Bool.false_ne_true (Sign.mark.inj (h0.symm.trans h1))

private def strip (b : Bool) : Set Band :=
  {v | v.val.val.1 ≠ zero ∨ v.val.val.2.1 = mark b}

private theorem band_upper : Topology.IsUpperSet Band :=
  upper_subspace ((open_cap false).inter (open_cap true))

private theorem open_strip (b : Bool) : IsOpen (strip b) := by
  have := band_upper
  apply Topology.IsUpperSet.isOpen_iff_isUpperSet.mpr
  rintro x y h (hx | hx)
  · exact Or.inl (stay h.1 hx)
  exact Or.inr ((persist h.2.1 (by simp [hx])).symm.trans hx)

private theorem inherited {X : Type} [PartialOrder X] [TopologicalSpace X]
    [Topology.IsUpperSet X] {s : Set X} (hs : IsOpen s) : Topology.IsUpperSet s := by
  constructor
  ext U
  change IsOpen U ↔ IsUpperSet U
  rw [hs.isOpenEmbedding_subtypeVal.isOpen_iff_image_isOpen,
    Topology.IsUpperSet.isOpen_iff_isUpperSet]
  constructor
  · intro h x y hxy hx
    obtain ⟨z, hz, he⟩ := h (show x.val ≤ y.val from hxy) ⟨x, hx, rfl⟩
    exact (Subtype.ext he : z = y) ▸ hz
  rintro h _ y hxy ⟨x, hx, rfl⟩
  have hy := Topology.IsUpperSet.isOpen_iff_isUpperSet.mp hs hxy x.property
  exact ⟨⟨y, hy⟩, h (show x ≤ ⟨y, hy⟩ from hxy) hx, rfl⟩

private def slide (b : Bool) (z : Sign → Sign) (hz : z (mark b) = mark b)
    (v : strip b) : strip b :=
  let x := v.val.val.val.1
  let y := z v.val.val.val.2.1
  let hv : x ≠ zero ∨ y = mark b := v.property.imp_right fun h ↦ (congrArg z h).trans hz
  let h : x ≠ zero ∨ y ≠ zero ∨ zero ≠ zero :=
    hv.imp_right fun hy ↦ Or.inl (by simp [hy])
  ⟨⟨⟨(x, y, zero), h⟩, by simpa [cap] using h⟩, hv⟩

private theorem contractible_strip (b : Bool) : ContractibleSpace (strip b) := by
  have := band_upper
  have := inherited (open_strip b)
  let f : C(strip b, strip b) :=
    ⟨slide b (keep b) (by simp [keep]), by
      apply Topology.IsUpperSet.monotone_iff_continuous.mp
      exact fun _ _ h ↦ ⟨h.1, mono_keep b h.2.1, le_rfl⟩⟩
  let g : C(strip b, strip b) :=
    ⟨slide b (fun _ ↦ mark b) rfl, by
      apply Topology.IsUpperSet.monotone_iff_continuous.mp
      exact fun _ _ h ↦ ⟨h.1, le_rfl, le_rfl⟩⟩
  have h {u v : C(strip b, strip b)} (hu : ∀ x, v x ≤ u x) : u.Homotopic v :=
    SpecializationContractions.homotopic_of_specializes fun x ↦
      Topology.IsUpperSet.specializes_iff_le.mpr (hu x)
  refine (contractible_iff_id_nullhomotopic _).mpr ⟨⟨north b, Or.inr rfl⟩, ?_⟩
  have h₁ : (ContinuousMap.id _).Homotopic f := h fun _ ↦ ⟨le_rfl, keep_le _ _, bottom _⟩
  have h₂ : g.Homotopic f := by
    refine h fun x ↦ ⟨le_rfl, ?_, le_rfl⟩
    change keep b _ ≤ mark b
    unfold keep
    split
    · exact le_of_eq (by assumption)
    exact bottom _
  exact (h₁.trans h₂.symm).trans (h fun _ ↦ ⟨bottom _, le_rfl, le_rfl⟩)

private abbrev Core := ↥(strip false ∩ strip true)

private def block (b : Bool) : Set Core :=
  {v | v.val.val.val.1 = mark b}

private theorem core_torsionFree : TorsionFreeHomologySpace Core := by
  have := band_upper
  have := inherited ((open_strip false).inter (open_strip true))
  have ho (b) : IsOpen (block b) := by
    apply Topology.IsUpperSet.isOpen_iff_isUpperSet.mpr
    intro x y h hx
    change x.val.val.val.1 = mark b at hx
    exact (persist h.1 (by simp [hx])).symm.trans hx
  have hc (b) : ContractibleSpace (block b) := by
    have := inherited (ho b)
    let p : block b := ⟨⟨east b, by simp [strip, east]⟩, rfl⟩
    refine SpecializationContractions.contractible_of_extremum p (.inl fun v ↦ ?_)
    apply Topology.IsUpperSet.specializes_iff_le.mpr
    change (mark b, zero, zero) ≤ v.val.val.val.val
    exact ⟨le_of_eq (show v.val.val.val.val.1 = mark b from v.property).symm, bottom _, bottom _⟩
  have cover : block false ∪ block true = univ := by
    apply eq_univ_of_forall
    intro v
    cases he : v.val.val.val.1 with
    | zero =>
      have ha := v.property.1.resolve_left (not_not.mpr he)
      have hb := v.property.2.resolve_left (not_not.mpr he)
      exact (Bool.false_ne_true (Sign.mark.inj (ha.symm.trans hb))).elim
    | mark b =>
      cases b
      · exact Or.inl he
      exact Or.inr he
  apply torsionFree_of_cover (ho false) (ho true) cover (hc false) (hc true)
  have : IsEmpty (block false ∩ block true : Set Core) := by
    refine ⟨fun v ↦ ?_⟩
    exact Bool.false_ne_true (Sign.mark.inj (v.property.1.symm.trans v.property.2))
  exact TotallyPathDisconnectedSpace.torsionFreeHomologySpace

private theorem band_torsionFree : TorsionFreeHomologySpace Band := by
  refine torsionFree_of_cover (open_strip false) (open_strip true) ?_
    (contractible_strip false) (contractible_strip true) core_torsionFree
  apply eq_univ_of_forall
  intro v
  rcases band_mem v with hx | hy
  · exact Or.inl (Or.inl hx)
  cases he : v.val.val.2.1 with
  | zero => exact (hy he).elim
  | mark b =>
    cases b
    · exact Or.inl (Or.inr he)
    exact Or.inr (Or.inr he)

/-- All integral singular homology groups of the nonzero sign triples are torsion-free. -/
theorem sheet_torsionFree : TorsionFreeHomologySpace Sheet := by
  refine torsionFree_of_cover (open_cap false) (open_cap true) ?_
    (cap_contractible false) (cap_contractible true) band_torsionFree
  apply eq_univ_of_forall
  intro v
  rcases v.property with hx | hy | hz
  · exact Or.inl (Or.inl hx)
  · exact Or.inl (Or.inr (Or.inl hy))
  cases he : v.val.2.2 with
  | zero => exact (hz he).elim
  | mark b =>
    cases b
    · exact Or.inl (Or.inr (Or.inr he))
    exact Or.inr (Or.inr (Or.inr he))

end TopologyByExample.SignTriples
