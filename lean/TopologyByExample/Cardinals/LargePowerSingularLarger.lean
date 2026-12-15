/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Cardinals.LargePowerSingularPower
public import TopologyByExample.Cardinals.LargePowerPlateauDense -- Dense refinement
import TopologyByExample.Crosswalk.AssertDecl

/-!
# Raising the Lindelöf degree of layered spaces

Keep all positive layers as a dense set and make the bottom layer
closed discrete by a neighbourhood refinement. In larger countable powers,
any dense set of the original density omits enough points for the same
argument. Density of the retained set prevents an increase in cellularity.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

open Set Cardinal Function

namespace TopologyByExample.Cardinals
namespace PlateauDense

variable {X : Type} [TopologicalSpace X] {D : Set X}

theorem cellularity_le_of_dense (hd : Dense D) : cellularity (Point D) ≤ cellularity X := by
  refine (cellularity_le_iff (aleph0_le_cellularity X)).mpr ?_
  intro S ho hdj
  have h (U : S) : ∃ (x : Point D) (V : Set X), IsOpen V ∧ x.val ∈ V ∧ cut x V ⊆ U.val := by
    obtain ⟨x, hx⟩ := (ho _ U.property).2
    exact ⟨x, open_iff.mp (ho _ U.property).1 x hx⟩
  choose x V hv hx hs using h
  have hdisj {U W : S} (hne : U ≠ W) : Disjoint (V U) (V W) := by
    refine disjoint_left.mpr fun z hz hz' ↦ ?_
    obtain ⟨y, hy, hyD⟩ := hd.inter_open_nonempty _ ((hv U).inter (hv W)) ⟨z, hz, hz'⟩
    exact disjoint_left.mp (hdj U.property W.property (fun he ↦ hne (Subtype.ext he)))
      (hs U (a := ⟨y⟩) (Or.inr ⟨hy.1, hyD⟩)) (hs W (Or.inr ⟨hy.2, hyD⟩))
  have hinj : Injective V := by
    intro U W he
    by_contra hne
    exact disjoint_left.mp (hdisj hne) (hx U) (he ▸ hx U)
  rw [← mk_range_eq V hinj]
  refine (cellularity_le_iff (aleph0_le_cellularity X)).mp le_rfl (range V) ?_ ?_
  · rintro _ ⟨U, rfl⟩
    exact ⟨hv U, (x U).val, hx U⟩
  · rintro _ ⟨U, rfl⟩ _ ⟨W, rfl⟩ hne
    exact hdisj (fun h ↦ hne (congrArg V h))

theorem le_density (D : Set X) : density X ≤ density (Point D) := by
  refine density_le_of_continuous_surjective (f := Point.val) (continuous_def.mpr ?_)
    (fun x ↦ ⟨⟨x⟩, rfl⟩)
  intro V hv
  refine open_iff.mpr fun x hx ↦ ⟨V, hv, hx, ?_⟩
  rintro y (rfl | hy)
  · exact hx
  exact hy.1

theorem density_le {μ : Cardinal.{0}} (hm : ℵ₀ ≤ μ) (hd : Dense D) (hD : #D ≤ μ) :
    density (Point D) ≤ μ := by
  refine (density_le_iff hm).mpr ⟨Point.mk '' D, ?_, mk_image_le.trans hD⟩
  rw [dense_iff_inter_open]
  rintro U ho ⟨x, hx⟩
  obtain ⟨V, hv, hxv, hvs⟩ := open_iff.mp ho x hx
  obtain ⟨z, hz, hzd⟩ := hd.inter_open_nonempty V hv ⟨_, hxv⟩
  exact ⟨⟨z⟩, hvs (Or.inr ⟨hz, hzd⟩), z, hzd, rfl⟩

theorem mk_compl_le_lindelofDegree (D : Set X) : #(Dᶜ : Set X) ≤ lindelofDegree (Point D) := by
  let U : Point D → Set (Point D) := fun x ↦ cut x univ
  have hu (x : Point D) : IsOpen (U x) := open_cut x isOpen_univ trivial
  have hcov : (⋃ x, U x) = Set.univ := eq_univ_of_forall fun x ↦ mem_iUnion.mpr ⟨x, Or.inl rfl⟩
  obtain ⟨J, hj, hJ⟩ := exists_indexed_subcover_of_lindelofDegree_le le_rfl hu hcov
  simp only [lift_id] at hj
  have hsub : Dᶜ ⊆ Point.val '' J := by
    intro x hx
    have hmem : (⟨x⟩ : Point D) ∈ ⋃ j ∈ J, U j := hJ.symm ▸ mem_univ _
    obtain ⟨j, hjJ, h⟩ := mem_iUnion₂.mp hmem
    exact h.elim (fun he ↦ ⟨j, hjJ, congrArg Point.val he.symm⟩) fun h' ↦ (hx h'.2).elim
  exact (mk_le_mk_of_subset hsub).trans (mk_image_le.trans hj)

private theorem exists_vec [Infinite X] [T2Space X] {κ μ θ : Cardinal.{0}}
    (hk : ℵ₀ ≤ κ) (hkm : κ ≤ μ) (hmt : μ ≤ θ)
    (hc : cellularity X ≤ κ) (hχ : character X = ℵ₀) (hs : card X = θ)
    (D : Set X) (hd : Dense D) (hD : #D ≤ μ) (hcD : θ ≤ #(Dᶜ : Set X)) :
    ∃ (Y : Type) (_ : TopologicalSpace Y) (d : Cardinal.{0}),
      Infinite Y ∧ T2Space Y ∧ density X ≤ d ∧ d ≤ μ ∧
      classicSixVec Y = ![κ, d, θ, θ, ℵ₀, θ] := by
  let e : Point D ≃ X := ⟨Point.val, Point.mk, fun _ ↦ rfl, fun _ ↦ rfl⟩
  have : Infinite (Point D) := Infinite.of_injective _ e.symm.injective
  have hcard : card (Point D) = θ := by rw [card_eq_mk, mk_congr e, ← card_eq_mk, hs]
  have hcell := (cellularity_le_of_dense hd).trans hc
  have hL := le_antisymm ((lindelofDegree_le_card _).trans hcard.le)
    (hcD.trans (mk_compl_le_lindelofDegree D))
  have hχ' := le_antisymm ((character_le D).trans hχ.le) (aleph0_le_character _)
  have hkt := hkm.trans hmt
  have hw := le_antisymm ((weight_le_max_card_character _).trans
    (max_le hcard.le (hχ'.le.trans (hk.trans hkt)))) (hL.ge.trans (lindelofDegree_le_weight _))
  have := DiscreteCard.infinite hk
  refine ⟨Point D ⊕ DiscreteCard κ, inferInstance, max (density (Point D)) κ, inferInstance,
    inferInstance, (le_density D).trans (le_max_left _ _),
    max_le (density_le (hk.trans hkm) hd hD) hkm, ?_⟩
  funext i
  rw [classicSixVec_sum]
  fin_cases i <;> simp [classicSixVec, hcell, hw, hL, hχ', hcard, hkt,
    DiscreteCard.cellularity_eq hk, DiscreteCard.density_eq hk, DiscreteCard.weight_eq hk,
    DiscreteCard.lindelofDegree_eq hk, DiscreteCard.character_eq, DiscreteCard.card_eq hk]

end PlateauDense

namespace Layers
variable {μ θ : Cardinal.{0}}

private theorem dense_positive (s : Scheme (aleph 1) μ) : Dense {x : Point s | x.tag ≠ []} := by
  rw [dense_iff_inter_open]
  rintro U ho ⟨x, hx⟩
  obtain ⟨n, hn⟩ := Point.open_iff.mp ho x hx
  let f (i : Fin (x.tag.length + 1)) := x.condition n i
  obtain ⟨a, ha⟩ := Point.record_surjective s (List.ofFn f)
  let y : Point s := ⟨x.tag ++ [n], .inl a⟩
  refine ⟨y, hn ⟨0, by simp [Point.level, y], ?_, ?_, ?_⟩, by simp [y]⟩
  · intro i hi
    change i < x.tag.length at hi
    simp [Point.intensity, y, List.getElem?_append_left hi, List.getElem?_eq_getElem hi]
  · simp [Point.intensity, y, Point.level]
  · intro i hi
    change i ≤ x.tag.length at hi
    have hy : i < y.level := by simpa [Point.level, y] using hi
    have he : y.condition 0 i = f ⟨i, Nat.lt_succ_of_le hi⟩ := by
      rw [Point.condition, ite_eq_left hy]
      change (Point.record s a)[i]?.getD s.bot = _
      rw [ha, List.getElem?_eq_getElem (by simpa using hi), List.getElem_ofFn]
      rfl
    rw [he]

private theorem exists_same (s : Scheme (aleph 1) μ) :
    ∃ (X : Type) (_ : TopologicalSpace X) (d : Cardinal.{0}), Infinite X ∧ T2Space X ∧
      density (Point s) ≤ d ∧ d ≤ μ ∧ classicSixVec X = ![aleph 1, d, μ, μ, ℵ₀, μ] := by
  let D := {x : Point s | x.tag ≠ []}
  refine PlateauDense.exists_vec s.countable_le s.le le_rfl (Point.cellularity_le s)
    (Point.character_eq s) (Point.card_eq s) D (dense_positive s)
    ((mk_subtype_le _).trans_eq (Point.mk_point s)) (s.mk_A.ge.trans ?_)
  exact mk_le_of_injective (f := fun a : s.A ↦
    (⟨⟨[], .inl a⟩, by simp [D]⟩ : ↥(Dᶜ))) fun _ _ he ↦
      Sum.inl.inj (congrArg Point.label (congrArg Subtype.val he))

/-- Raise the Lindelöf degree to the size of the layer scheme. -/
theorem exists_L_le {L : Cardinal.{0}} (s : Scheme (aleph 1) L) :
    ∃ (X : Type) (_ : TopologicalSpace X) (d w : Cardinal.{0}), Infinite X ∧ T2Space X ∧
      d ≤ L ∧ w ≤ L ∧ classicSixVec X = ![aleph 1, d, w, L, ℵ₀, L] := by
  obtain ⟨X, t, d, hi, ht, _, hd, hv⟩ := exists_same s
  exact ⟨X, t, d, L, hi, ht, hd, le_rfl, hv⟩

/-- A refinement of the layered space or its countable power with maximal
Lindelöf degree, retaining the original density and first countability. -/
theorem exists_largerL (s : Scheme (aleph 1) μ) (hd : density (Point s) = μ)
    (h : θ = μ ∨ θ = μ ^ ℵ₀) :
    ∃ (X : Type) (_ : TopologicalSpace X), Infinite X ∧ T2Space X ∧
      classicSixVec X = ![aleph 1, μ, θ, θ, ℵ₀, θ] := by
  by_cases he : θ = μ
  · subst θ
    obtain ⟨X, t, d, hi, ht, hl, hu, hv⟩ := exists_same s
    rw [le_antisymm hu (hd.ge.trans hl)] at hv
    exact ⟨X, t, hi, ht, hv⟩
  obtain ⟨hc, hd', _, hχ, hs⟩ := power_bounds s hd
  rw [← h.resolve_left he] at hs
  have hmt := hd'.ge.trans ((density_le_card _).trans_eq hs)
  obtain ⟨D, hD, hdD⟩ := exists_dense_mk_le_density (ℕ → Point s)
  have hs' : #(univ : Set (ℕ → Point s)) = θ := by rw [mk_univ, ← card_eq_mk, hs]
  have hlt := (hdD.trans_eq hd').trans_lt ((lt_of_le_of_ne hmt (Ne.symm he)).trans_eq hs'.symm)
  have hcompl : #(Dᶜ : Set (ℕ → Point s)) = θ := by
    simpa only [Set.compl_eq_univ_sdiff] using (mk_sdiff_eq_left infinite_univ hlt).trans hs'
  obtain ⟨X, t, d, hi, ht, hl, hu, hv⟩ := PlateauDense.exists_vec s.countable_le s.le hmt
    hc hχ hs D hD (hdD.trans_eq hd') hcompl.ge
  rw [le_antisymm hu (hd'.ge.trans hl)] at hv
  exact ⟨X, t, hi, ht, hv⟩

assert_standard_axioms exists_L_le
assert_standard_axioms exists_largerL

end Layers
end TopologyByExample.Cardinals
