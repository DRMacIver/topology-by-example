/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.CdhStabilizers
public import TopologyByExample.Theorems.ClopenLocalization
public import Mathlib.Order.Filter.Germ.Basic

/-!
# Germs and supported homeomorphisms of second-countable CDH spaces

At any non-isolated point, continuum many different germs survive finite pointwise constraints.
Inside a clopen neighbourhood, the same holds even if the entire complement must be fixed.
A convergent sequence visits a clopen set missing its limit only finitely often.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section

open Cardinal Filter Topology TopologicalSpace Set

namespace TopologyByExample.HomeoGroups

/-- A countable family of uncountable sets admits distinct representatives outside a given
countable set. -/
private theorem pick_outside_countable {X I : Type*} [Countable I] {D : Set X}
    (hc : D.Countable) (U : I → Set X) (hu : ∀ i, ¬(U i).Countable) :
    ∃ f : I → X, Function.Injective f ∧ ∀ i, f i ∈ U i ∧ f i ∉ D := by
  classical
  obtain ⟨r, hr⟩ := Countable.exists_injective_nat I
  have wf : WellFounded (fun i j ↦ r i < r j) := (measure r).wf
  have step (i : I) (old : ∀ j, r j < r i → X) :
      ∃ x ∈ U i, x ∉ D ∧ ∀ j (h : r j < r i), x ≠ old j h := by
    let g (j : {j // r j < r i}) := old j.val j.property
    obtain ⟨x, hx, hn⟩ := not_subset.mp (show ¬U i ⊆ D ∪ range g from
      fun h ↦ hu i ((hc.union (countable_range g)).mono h))
    exact ⟨x, hx, fun h ↦ hn (Or.inl h), fun j h he ↦ hn (Or.inr ⟨⟨j, h⟩, he.symm⟩)⟩
  let f : I → X := wf.fix fun i old ↦ (step i old).choose
  have hf (i : I) : f i ∈ U i ∧ f i ∉ D ∧ ∀ j, r j < r i → f i ≠ f j := by
    have he : f i = (step i (fun j _ ↦ f j)).choose := by
      dsimp only [f]
      rw [WellFounded.fix_eq]
    rw [he]
    exact (step i (fun j _ ↦ f j)).choose_spec
  refine ⟨f, fun i j he ↦ ?_, fun i ↦ ⟨(hf i).1, (hf i).2.1⟩⟩
  rcases lt_trichotomy (r i) (r j) with h | h | h
  · exact ((hf j).2.2 i h he.symm).elim
  · exact hr h
  · exact ((hf i).2.2 j h he).elim

/-- At any non-isolated point of a second-countable CDH space there are continuum many
countable dense supersets of a given countable dense set with pairwise distinct germs. -/
theorem germ_codes {X : Type*} [TopologicalSpace X] [SecondCountableTopology X]
    [CountableDenseHomogeneousSpace X] {x : X} (hx : ¬IsOpen ({x} : Set X)) {D : Set X}
    (hc : D.Countable) (hd : Dense D) :
    ∃ A : Set ℕ → Set X, (∀ s, D ⊆ A s ∧ (A s).Countable ∧ Dense (A s)) ∧
      ∀ s t, (∀ᶠ y in 𝓝 x, y ∈ A s ↔ y ∈ A t) → s = t := by
  obtain ⟨b, hb, _, hB⟩ := exists_countable_basis X
  let B := {U ∈ b | x ∈ U}
  have : Countable B := (hb.mono (show B ⊆ b from fun _ h ↦ h.1)).to_subtype
  obtain ⟨f, hi, hf⟩ := pick_outside_countable hc (fun p : B × ℕ ↦ p.1.val)
    (fun p h ↦ hx (CdhOrbits.isOpen_singleton_of_countable_open
      (hB.isOpen p.1.property.1) h p.1.property.2))
  let A (s : Set ℕ) := D ∪ f '' {p | p.2 ∈ s}
  have mem (s : Set ℕ) (p : B × ℕ) : f p ∈ A s ↔ p.2 ∈ s := by
    simp [A, (hf p).2, hi.mem_set_image]
  refine ⟨A, fun s ↦ ⟨subset_union_left, hc.union ((to_countable _).image f),
    hd.mono subset_union_left⟩, fun s t he ↦ ?_⟩
  obtain ⟨U, hUb, hxU, hU⟩ := hB.mem_nhds_iff.mp he
  ext n
  let p : B × ℕ := (⟨U, hUb, hxU⟩, n)
  exact (mem s p).symm.trans ((hU (hf p).1).trans (mem t p))

universe u

variable {X : Type u} [TopologicalSpace X]

/-- Germs at a fixed point of homeomorphisms fixing a prescribed set pointwise. -/
def germsFixing (x : X) (F : Set X) : Set (Germ (𝓝 x) X) :=
  (fun g : X ≃ₜ X ↦ Germ.ofFun (g : X → X)) '' pointwiseStabilizer (insert x F)

variable [SecondCountableTopology X] [CountableDenseHomogeneousSpace X]

/-- Realise continuum many germs fixing a set whenever finite constraints suffice to
realise a germ by a homeomorphism fixing that set and the base point. -/
private theorem mk_germsFixing_of_localization {x : X} (hx : ¬IsOpen ({x} : Set X))
    {K E : Set X} (hE : E.Finite)
    (hloc : ∀ g : X ≃ₜ X, (∀ z ∈ E, g z = z) →
      ∃ k : X ≃ₜ X, k ∈ pointwiseStabilizer (insert x K) ∧
        (k : X → X) =ᶠ[𝓝 x] (g : X → X)) :
    #(germsFixing x K) = 𝔠 := by
  classical
  have : T0Space X := separable_cdh_t0Space
  refine le_antisymm (mk_image_le.trans ((mk_set_le _).trans mk_homeomorph_le_continuum)) ?_
  obtain ⟨S, hc, hd⟩ := exists_countable_dense X
  let D := S ∪ E
  have hD : D.Countable := hc.union hE.countable
  have hdD : Dense D := hd.mono subset_union_left
  obtain ⟨A, hA, hsep⟩ := germ_codes hx hD hdD
  choose g hg using fun s ↦ CountableDenseHomogeneousSpace.out (A s) D
    (hA s).2.1 (hA s).2.2 hD hdD
  have hmem (s : Set ℕ) (z : X) : g s z ∈ D ↔ z ∈ A s := by
    rw [← hg s, (g s).injective.mem_set_image]
  let r : Set ℕ → E → D := fun s z ↦
    ⟨g s z, (hmem s z).mpr ((hA s).1 (Or.inr z.property))⟩
  choose rep hrep using fun t : range r ↦ t.property
  let a (s : Set ℕ) := rep ⟨r s, mem_range_self s⟩
  have ha (s : Set ℕ) : r (a s) = r s := hrep _
  let f (s : Set ℕ) := (g s).trans (g (a s)).symm
  have hf (s : Set ℕ) (z : X) (hz : z ∈ E) : f s z = z := by
    have he : g (a s) z = g s z := congrArg Subtype.val (congrFun (ha s) ⟨z, hz⟩)
    exact (g (a s)).symm_apply_eq.mpr he.symm
  choose k hk he using fun s ↦ hloc (f s) (hf s)
  let code (s : Set ℕ) : (E → D) × germsFixing x K :=
    (r s, ⟨Germ.ofFun (k s : X → X), k s, hk s, rfl⟩)
  have hinj : Function.Injective code := by
    intro s t h
    have hr : r s = r t := congrArg Prod.fst h
    have hab : a s = a t := congrArg rep (Subtype.ext hr)
    have heq : (k s : X → X) =ᶠ[𝓝 x] (k t : X → X) :=
      Germ.coe_eq.mp (congrArg (fun z ↦ z.2.val) h)
    apply hsep
    filter_upwards [(he s).symm.trans (heq.trans (he t))] with y hy
    change (g (a s)).symm (g s y) = (g (a t)).symm (g t y) at hy
    rw [hab] at hy
    rw [← hmem, ← hmem, (g (a t)).symm.injective hy]
  have bound : 𝔠 ≤ #(E → D) * #(germsFixing x K) := by
    simpa [mk_prod, mk_set] using lift_mk_le_lift_mk_of_injective hinj
  have : Finite E := hE.to_subtype
  have : Countable D := hD.to_subtype
  exact le_of_not_gt fun h ↦ (mul_lt_of_lt aleph0_le_continuum
    (mk_le_aleph0.trans_lt aleph0_lt_continuum) h).not_ge bound

/-- Even when fixing finitely many prescribed points there are continuum many distinct
germs at any non-isolated point, fixing the point itself. -/
theorem mk_germsFixing_finite {x : X} (hx : ¬IsOpen ({x} : Set X)) {F : Set X}
    (hF : F.Finite) : #(germsFixing x F) = 𝔠 :=
  mk_germsFixing_of_localization hx (hF.insert x) fun g hg ↦ ⟨g, hg, .rfl⟩

/-- A clopen neighbourhood need only meet the prescribed fixed set in finitely many points.
All points outside the neighbourhood can be fixed as well. -/
theorem mk_germsFixing_clopen {x : X} (hx : ¬IsOpen ({x} : Set X)) {C K : Set X}
    (hC : IsClopen C) (hxC : x ∈ C) (hK : (K ∩ C).Finite) :
    #(germsFixing x (K ∪ Cᶜ)) = 𝔠 := by
  have : OpenOrbitsSpace X := ⟨CdhLocallyCompact.isOpen_orbit⟩
  obtain ⟨E, hE, hloc⟩ := localize_clopen hC hxC (hK.insert x)
  apply mk_germsFixing_of_localization hx hE
  intro g hg
  obtain ⟨k, hk, hout, he⟩ := hloc g hg
  refine ⟨k, ?_, he⟩
  rintro z (rfl | hz | hz)
  · exact hk _ (mem_insert _ _)
  · by_cases h : z ∈ C
    · exact hk z (Or.inr ⟨hz, h⟩)
    · exact hout z h
  · exact hout z hz

/-- Any fixed set meeting a clopen neighbourhood of a non-isolated point in only finitely
many points has a pointwise stabilizer of cardinality continuum. -/
theorem mk_pointwiseStabilizer_of_clopen {x : X} (hx : ¬IsOpen ({x} : Set X)) {C K : Set X}
    (hC : IsClopen C) (hxC : x ∈ C) (hK : (K ∩ C).Finite) :
    #(pointwiseStabilizer K) = 𝔠 := by
  have : T0Space X := separable_cdh_t0Space
  refine le_antisymm ((mk_set_le _).trans mk_homeomorph_le_continuum) ?_
  rw [← mk_germsFixing_clopen hx hC hxC hK]
  exact mk_image_le.trans (mk_le_mk_of_subset fun _ hg z hz ↦ hg z (Or.inr (Or.inl hz)))

/-- A convergent sequence together with its limit admits continuum many pointwise
symmetries if a clopen set separates the limit from a non-isolated point. -/
theorem mk_pointwiseStabilizer_convergent {u : ℕ → X} {p : X} (hu : Tendsto u atTop (𝓝 p))
    {C : Set X} (hC : IsClopen C) (hp : p ∉ C) {x : X} (hxC : x ∈ C)
    (hx : ¬IsOpen ({x} : Set X)) : #(pointwiseStabilizer (insert p (range u))) = 𝔠 := by
  apply mk_pointwiseStabilizer_of_clopen hx hC hxC
  have hev : ∀ᶠ n in cofinite, u n ∉ C := by
    rw [Nat.cofinite_eq_atTop]
    exact hu.eventually (hC.isClosed.isOpen_compl.eventually_mem hp)
  refine ((eventually_cofinite.mp hev).image u).subset ?_
  rintro _ ⟨rfl | ⟨n, rfl⟩, h⟩
  · exact (hp h).elim
  · exact ⟨n, not_not.mpr h, rfl⟩

/-- In a disconnected second-countable CDH space without isolated points, every
convergent sequence and its limit have continuum many pointwise symmetries. -/
theorem mk_pointwiseStabilizer_convergent_of_disconnected (hd : ¬PreconnectedSpace X)
    (hi : ¬HasIsolatedPoint X) {u : ℕ → X} {p : X} (hu : Tendsto u atTop (𝓝 p)) :
    #(pointwiseStabilizer (insert p (range u))) = 𝔠 := by
  rw [preconnectedSpace_iff_clopen] at hd
  push Not at hd
  obtain ⟨C, hC, hne, hproper⟩ := hd
  by_cases hp : p ∈ C
  · obtain ⟨x, hx⟩ := nonempty_compl.mpr hproper
    exact mk_pointwiseStabilizer_convergent hu hC.compl (not_not.mpr hp) hx
      (fun h ↦ hi ⟨x, h⟩)
  · obtain ⟨x, hx⟩ := hne
    exact mk_pointwiseStabilizer_convergent hu hC hp hx (fun h ↦ hi ⟨x, h⟩)

/-- In the crowded zero-dimensional case a set determines all homeomorphisms precisely
when it is dense. Otherwise its pointwise stabilizer has cardinality continuum. -/
theorem mk_pointwiseStabilizer_zeroDimensional [ZeroDimensionalSpace X]
    (hi : ¬HasIsolatedPoint X) (K : Set X) :
    (Dense K → #(pointwiseStabilizer K) = 1) ∧
    (¬Dense K → #(pointwiseStabilizer K) = 𝔠) := by
  have : T0Space X := separable_cdh_t0Space
  constructor
  · intro hd
    have : Nonempty (pointwiseStabilizer K) := ⟨⟨Homeomorph.refl X, fun _ _ ↦ rfl⟩⟩
    have : Subsingleton (pointwiseStabilizer K) := by
      refine ⟨fun g h ↦ Subtype.ext (Homeomorph.ext fun x ↦ ?_)⟩
      exact congrFun (Continuous.ext_on hd g.val.continuous h.val.continuous
        (fun z hz ↦ (g.property z hz).trans (h.property z hz).symm)) x
    exact mk_eq_one _
  · intro hd
    obtain ⟨x, hx⟩ := not_forall.mp hd
    obtain ⟨C, hC, hxC, hsub⟩ := exists_isClopen_mem_of_isOpen
      (isClosed_closure (s := K)).isOpen_compl hx
    apply mk_pointwiseStabilizer_of_clopen (fun h ↦ hi ⟨x, h⟩) hC hxC
    exact Set.finite_empty.subset fun z hz ↦ (hsub hz.2 (subset_closure hz.1)).elim

end TopologyByExample.HomeoGroups
