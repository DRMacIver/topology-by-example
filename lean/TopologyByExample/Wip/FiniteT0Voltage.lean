/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.Theorems.HomeomorphismGroupProperties
public import TopologyByExample.Wip.FiniteT0FullAsphericalCertCovering
public import TopologyByExample.Slices.FiniteT0.PromotedCorePart02

/-!
# Coverings from group-valued edge labels

Along an increasing edge, multiply the group coordinate on the right by the label.
The triangle law makes successive lifts agree with the direct lift. Downward lifts use
the inverse label. Thus the projection is an order covering, and left multiplication
acts simply transitively on its fibres. For a connected total space, uniqueness of lifts
shows that these translations exhaust the deck transformations.
An open-cover induction computes the monodromy of this projection. For the generator
labelling of the edge-path group it gives a simply connected cover.

This is the poset construction of Cianci (arXiv:1907.02624, Theorem 3.14), using the
upper-set convention. In his notation the functor assigns the inverse label to an
increasing edge.

This file was written by Codex (OpenAI's AI model) working under the direction of
Deklan Webster.
-/

@[expose] public section

namespace TopologyByExample.FinitePoset.EdgePath

universe u v

variable {X : Type u} [PartialOrder X] {G : Type v} [Group G] {L : Edge X → G}

/-- Points in the covering associated to a cocycle. -/
@[ext]
structure Voltage (hL : IsCocycle L) where
  /-- Projection to the base poset. -/
  proj : X
  /-- Coordinate in the fibre. -/
  coord : G

namespace Voltage

variable (hL : IsCocycle L)

/-- Forgetting the order gives the cartesian product. -/
def equivProd : Voltage hL ≃ X × G where
  toFun p := (p.proj, p.coord)
  invFun p := ⟨p.1, p.2⟩
  left_inv _ := rfl
  right_inv _ := rfl

instance [Finite X] [Finite G] : Finite (Voltage hL) :=
  Finite.of_injective _ (equivProd hL).injective

theorem card : Nat.card (Voltage hL) = Nat.card X * Nat.card G := by
  rw [Nat.card_congr (equivProd hL), Nat.card_prod]

/-- The group coordinate identifies each fibre with the labelling group. -/
def fiberEquiv (x : X) : {p : Voltage hL // p.proj = x} ≃ G where
  toFun p := p.val.coord
  invFun g := ⟨⟨x, g⟩, rfl⟩
  left_inv p := Subtype.ext (Voltage.ext p.property.symm rfl)
  right_inv _ := rfl

theorem surjective_proj : Function.Surjective (proj (hL := hL)) :=
  fun x ↦ ⟨⟨x, 1⟩, rfl⟩

noncomputable instance : PartialOrder (Voltage hL) where
  le p q := p.proj ≤ q.proj ∧ p.coord * eps L p.proj q.proj = q.coord
  le_refl p := ⟨le_rfl, by simp⟩
  le_trans p q r hpq hqr := ⟨hpq.1.trans hqr.1, by
    rw [← eps_mul hL hpq.1 hqr.1, ← mul_assoc, hpq.2, hqr.2]⟩
  le_antisymm p q hpq hqp := by
    have h := le_antisymm hpq.1 hqp.1
    exact Voltage.ext h (by simpa only [h, eps_self, mul_one] using hpq.2)

noncomputable instance : TopologicalSpace (Voltage hL) := Topology.upperSet _
instance : Topology.IsUpperSet (Voltage hL) := ⟨rfl⟩

instance : T0Space (Voltage hL) := by
  refine (t0Space_iff_inseparable _).mpr fun p q h ↦ le_antisymm ?_ ?_
  · exact Topology.IsUpperSet.specializes_iff_le.mp h.specializes'
  · exact Topology.IsUpperSet.specializes_iff_le.mp h.specializes

theorem le_iff (p q : Voltage hL) :
    p ≤ q ↔ p.proj ≤ q.proj ∧ p.coord * eps L p.proj q.proj = q.coord := Iff.rfl

/-- The triangle law gives order reflection above each point, and cancellation gives
uniqueness of downward lifts. -/
theorem isOrderCovering : IsOrderCovering (proj (hL := hL)) := by
  refine ⟨fun _ _ h ↦ h.1, ?_, ?_, ?_, ?_⟩
  · intro a x y hx hy hxy
    exact ⟨hxy, by rw [← hx.2, mul_assoc, eps_mul hL hx.1 hxy, hy.2]⟩
  · intro a x hx
    exact ⟨⟨x, a.coord * eps L a.proj x⟩, ⟨hx, rfl⟩, rfl⟩
  · intro a x y hx hy hxy
    refine Voltage.ext hxy (mul_right_cancel (b := eps L y.proj a.proj) ?_)
    rw [← hxy, hx.2, hxy, hy.2]
  · intro a x hx
    exact ⟨⟨x, a.coord * (eps L x a.proj)⁻¹⟩, ⟨hx, inv_mul_cancel_right _ _⟩, rfl⟩

/-- Projection is a topological covering for the upper-set topologies. -/
theorem isCoveringMap [TopologicalSpace X] [Topology.IsUpperSet X] :
    IsCoveringMap (proj (hL := hL)) :=
  (isOrderCovering hL).isCoveringMap

/-- Left translation preserves the order since the labels act on the right. -/
def translation (g : G) : Voltage hL ≃o Voltage hL where
  toFun p := ⟨p.proj, g * p.coord⟩
  invFun p := ⟨p.proj, g⁻¹ * p.coord⟩
  left_inv p := Voltage.ext rfl (inv_mul_cancel_left _ _)
  right_inv p := Voltage.ext rfl (mul_inv_cancel_left _ _)
  map_rel_iff' := by
    intro p q
    change (p.proj ≤ q.proj ∧ g * p.coord * eps L p.proj q.proj = g * q.coord) ↔ p ≤ q
    rw [le_iff, mul_assoc, mul_right_inj]

/-- Left translation as a deck transformation. -/
def deck (g : G) : Voltage hL ≃ₜ Voltage hL where
  toEquiv := (translation hL g).toEquiv
  continuous_toFun := Topology.IsUpperSet.monotone_iff_continuous.mp (translation hL g).monotone
  continuous_invFun :=
    Topology.IsUpperSet.monotone_iff_continuous.mp (translation hL g).symm.monotone

@[simp]
theorem proj_deck (g : G) (p : Voltage hL) : (deck hL g p).proj = p.proj := rfl

theorem deck_mul (g k : G) (p : Voltage hL) :
    deck hL (g * k) p = deck hL g (deck hL k p) :=
  Voltage.ext rfl (mul_assoc _ _ _)

theorem deck_eq_self_iff (g : G) (p : Voltage hL) : deck hL g p = p ↔ g = 1 := by
  constructor
  · intro h
    exact mul_right_cancel ((congrArg coord h).trans (one_mul p.coord).symm)
  · rintro rfl
    exact Voltage.ext rfl (one_mul _)

/-- There is exactly one translation between two points in the same fibre. -/
theorem existsUnique_deck (p q : Voltage hL) (h : p.proj = q.proj) :
    ∃! g : G, deck hL g p = q := by
  refine ⟨q.coord * p.coord⁻¹, Voltage.ext h (inv_mul_cancel_right _ _), fun g hg ↦ ?_⟩
  exact mul_right_cancel ((congrArg coord hg).trans (inv_mul_cancel_right _ _).symm)

/-- On a connected total space, even a continuous self-map over the base is a translation. -/
theorem eq_deck [TopologicalSpace X] [Topology.IsUpperSet X] [ConnectedSpace (Voltage hL)]
    (f : Voltage hL → Voltage hL) (hf : Continuous f) (hp : ∀ p, (f p).proj = p.proj) :
    ∃! g : G, ⇑(deck hL g) = f := by
  obtain ⟨p⟩ := ‹ConnectedSpace (Voltage hL)›.toNonempty
  obtain ⟨g, hg, hu⟩ := existsUnique_deck hL p (f p) (hp p).symm
  exact ⟨g, (isCoveringMap hL).eq_of_comp_eq (deck hL g).continuous hf
    (funext fun q ↦ (hp q).symm) p hg, fun k hk ↦ hu k (congrFun hk p)⟩

/-- Left translations enumerate the deck transformations of a connected cover. -/
theorem card_deck [TopologicalSpace X] [Topology.IsUpperSet X] [ConnectedSpace (Voltage hL)] :
    Nat.card {f : Voltage hL ≃ₜ Voltage hL // ∀ p, (f p).proj = p.proj} = Nat.card G := by
  let d : G → {f : Voltage hL ≃ₜ Voltage hL // ∀ p, (f p).proj = p.proj} :=
    fun g ↦ ⟨deck hL g, proj_deck hL g⟩
  symm
  apply Nat.card_congr
  refine Equiv.ofBijective d ⟨?_, ?_⟩
  · intro g k h
    obtain ⟨p⟩ := ‹ConnectedSpace (Voltage hL)›.toNonempty
    exact mul_right_cancel (show g * p.coord = k * p.coord from
      congrArg (fun f ↦ (f.val p).coord) h)
  · intro f
    obtain ⟨g, hg, -⟩ := eq_deck hL f.val f.val.continuous f.property
    exact ⟨g, Subtype.ext (Homeomorph.ext fun p ↦ congrFun hg p)⟩

theorem not_homeomorphismFixedPointProperty [Nontrivial G] :
    ¬ HomeomorphismFixedPointProperty (Voltage hL) := by
  intro h
  obtain ⟨g, hg⟩ := exists_ne (1 : G)
  obtain ⟨p, hp⟩ := h.out (deck hL g)
  exact hg ((deck_eq_self_iff hL g p).mp hp)

theorem not_fixedPointProperty [Nontrivial G] : ¬ FixedPointProperty (Voltage hL) :=
  fun h ↦ not_homeomorphismFixedPointProperty hL ⟨fun f ↦ h.out f f.continuous⟩

open CategoryTheory Set

variable [TopologicalSpace X] [Topology.IsUpperSet X]

/-- The projected holonomy of a path upstairs is determined by its endpoint coordinates. -/
theorem holonomy_proj {p q : Voltage hL} (γ : Path.Homotopic.Quotient p q) :
    ((holonomy hL).map (FundamentalGroupoid.fromPath
      (γ.map ⟨proj, (isCoveringMap hL).continuous⟩)) : G) = q.coord⁻¹ * p.coord := by
  let F := FundamentalGroupoid.map (⟨proj, (isCoveringMap hL).continuous⟩ :
    C(Voltage hL, X)) ⋙ holonomy hL
  refine fundamentalGroupoid_openCover_induction (fun p : Voltage hL ↦ Ici p)
    isOpen_Ici' iUnion_Ici (fun {x y} f ↦ (F.map f : G) = y.as.coord⁻¹ * x.as.coord)
    ?_ ?_ ?_ (FundamentalGroupoid.fromPath γ)
  · intro x
    rw [F.map_id, inv_mul_cancel]
    rfl
  · intro x y z f g hf hg
    rw [F.map_comp, SingleObj.comp_as_mul, hf, hg]
    group
  · intro i a b δ hδ
    have ha : i ≤ a := hδ ⟨0, δ.source⟩
    have hb : i ≤ b := hδ ⟨1, δ.target⟩
    have hr : range (δ.map (isCoveringMap hL).continuous) ⊆ Ici i.proj := by
      rintro _ ⟨t, rfl⟩
      exact (show i ≤ δ t from hδ (mem_range_self t)).1
    exact (holonomy_map_fromPath hL _ _ hr).trans (by rw [← ha.2, ← hb.2]; group)

/-- Transport multiplies the initial coordinate on the right by the inverse holonomy. -/
theorem monodromy_coord {x y : X} (γ : Path.Homotopic.Quotient x y)
    (p : proj (hL := hL) ⁻¹' {x}) :
    ((isCoveringMap hL).monodromy γ p).val.coord =
      p.val.coord * ((holonomy hL).map (FundamentalGroupoid.fromPath γ) : G)⁻¹ := by
  have h := holonomy_proj hL ((isCoveringMap hL).liftPathQuotient γ p)
  rw [IsCoveringMap.map_liftPathQuotient] at h
  generalize (isCoveringMap hL).monodromy γ p = q at *
  rcases p with ⟨p, rfl : p.proj = x⟩
  rcases q with ⟨q, rfl : q.proj = y⟩
  rw [Path.Homotopic.Quotient.cast_rfl_rfl] at h
  change ((holonomy hL).map (FundamentalGroupoid.fromPath γ) : G) = q.coord⁻¹ * p.coord at h
  rw [h]
  group

/-- On an upward edge, transport multiplies on the right by its label. -/
theorem monodromy_up {x y : X} (h : x < y) (g : G) :
    ((isCoveringMap hL).monodromy (chartArrow x le_rfl h.le)
      ⟨⟨x, g⟩, rfl⟩).val.coord = g * L ⟨(x, y), h⟩ := by
  rw [monodromy_coord]
  change g * ((holonomy hL).map (chartArrow x le_rfl h.le) : G)⁻¹ = _
  rw [holonomy_map_chartArrow, eps_self, eps_of_lt L h, mul_one, inv_inv]

/-- The endpoint constraint on a lift is exactly one equation in the labelling group. -/
theorem exists_lift_iff (p q : Voltage hL) (γ : Path.Homotopic.Quotient p.proj q.proj) :
    (∃ δ : Path.Homotopic.Quotient p q,
      δ.map ⟨proj, (isCoveringMap hL).continuous⟩ = γ) ↔
    ((holonomy hL).map (FundamentalGroupoid.fromPath γ) : G) = q.coord⁻¹ * p.coord := by
  constructor
  · rintro ⟨δ, rfl⟩
    exact holonomy_proj hL δ
  · intro h
    let e : proj (hL := hL) ⁻¹' {p.proj} := ⟨p, rfl⟩
    have he : (isCoveringMap hL).monodromy γ e = ⟨q, rfl⟩ := by
      refine Subtype.ext (Voltage.ext ((isCoveringMap hL).monodromy γ e).property ?_)
      rw [monodromy_coord, h]
      change p.coord * (q.coord⁻¹ * p.coord)⁻¹ = q.coord
      group
    have hδ := (isCoveringMap hL).map_liftPathQuotient γ e
    generalize (isCoveringMap hL).liftPathQuotient γ e = δ at hδ
    revert δ
    rw [he]
    intro δ hδ
    exact ⟨δ, hδ.trans (Path.Homotopic.Quotient.cast_rfl_rfl _)⟩

/-- The image of the based loop classes upstairs is the kernel of holonomy. -/
theorem range_loops (p : Voltage hL) :
    range (fun δ : Path.Homotopic.Quotient p p ↦
      δ.map ⟨proj, (isCoveringMap hL).continuous⟩) =
    {γ | ((holonomy hL).map (FundamentalGroupoid.fromPath γ) : G) = 1} := by
  ext γ
  exact (exists_lift_iff hL p p γ).trans (by rw [inv_mul_cancel]; rfl)

/-- When holonomy classifies paths between each pair of endpoints, the cover is universal. -/
theorem simplyConnectedSpace_of_bijective [Nonempty X]
    (hb : ∀ x y : X, Function.Bijective (fun f : FundamentalGroupoid.mk x ⟶
      FundamentalGroupoid.mk y ↦ ((holonomy hL).map f : G))) :
    SimplyConnectedSpace (Voltage hL) := by
  obtain ⟨x⟩ := ‹Nonempty X›
  refine (simply_connected_iff_unique_homotopic _).mpr ⟨⟨⟨x, 1⟩⟩, fun p q ↦ ?_⟩
  obtain ⟨γ, hγ⟩ := (hb p.proj q.proj).surjective (q.coord⁻¹ * p.coord)
  obtain ⟨δ, -⟩ := (exists_lift_iff hL p q γ).mpr hγ
  refine ⟨⟨⟨δ⟩, fun ε ↦ (isCoveringMap hL).injective_path_homotopic_map p q ?_⟩⟩
  exact (hb p.proj q.proj).injective ((holonomy_proj hL ε).trans (holonomy_proj hL δ).symm)

/-- Simple connectivity of the total space is equivalent to holonomy classifying all
path classes between prescribed endpoints. -/
theorem simplyConnectedSpace_iff [Nonempty X] :
    SimplyConnectedSpace (Voltage hL) ↔
      ∀ x y : X, Function.Bijective (fun f : FundamentalGroupoid.mk x ⟶
        FundamentalGroupoid.mk y ↦ ((holonomy hL).map f : G)) := by
  refine ⟨fun h x y ↦ ?_, simplyConnectedSpace_of_bijective hL⟩
  have lift (g : G) (f : FundamentalGroupoid.mk x ⟶ FundamentalGroupoid.mk y) :
      (∃ δ : Path.Homotopic.Quotient (⟨x, g⟩ : Voltage hL) ⟨y, 1⟩,
        δ.map ⟨proj, (isCoveringMap hL).continuous⟩ = f) ↔ ((holonomy hL).map f : G) = g := by
    exact (exists_lift_iff hL ⟨x, g⟩ ⟨y, 1⟩ f).trans (by simp)
  constructor
  · intro f k hfk
    obtain ⟨δ, hδ⟩ := (lift _ f).mpr hfk
    obtain ⟨ε, hε⟩ := (lift ((holonomy hL).map k) k).mpr rfl
    rw [Subsingleton.elim δ ε] at hδ
    exact hδ.symm.trans hε
  · intro g
    obtain ⟨u⟩ := ((simply_connected_iff_unique_homotopic _).mp h).2 ⟨x, g⟩ ⟨y, 1⟩
    exact ⟨_, (lift g _).mp ⟨u.default, rfl⟩⟩

variable {x₀ : X} (T : RootedTree x₀) [DecidableLT X]

/-- The edge-path presentation identifies each set of arrows with the presented group. -/
theorem bijective_holonomy_gen (x y : X) :
    Function.Bijective (fun f : FundamentalGroupoid.mk x ⟶ FundamentalGroupoid.mk y ↦
      ((holonomy (isCocycle_gen T)).map f : EdgePathGroup T)) := by
  let e : (FundamentalGroupoid.mk x ⟶ FundamentalGroupoid.mk y) ≃ FundamentalGroup X x₀ :=
    { toFun := fun f ↦ End.of (T.route x ≫ f ≫ inv (T.route y))
      invFun := fun g ↦ inv (T.route x) ≫ g.asHom ≫ T.route y
      left_inv := by intro f; simp
      right_inv := by intro g; apply End.ext; simp }
  suffices ∀ f, (fundamentalGroupMulEquiv T) (e f) =
      ((holonomy (isCocycle_gen T)).map f : EdgePathGroup T) by
    rw [← funext this]
    exact (e.trans (fundamentalGroupMulEquiv T).toEquiv).bijective
  intro f
  change ((holonomy (isCocycle_gen T)).map
    (T.route x ≫ f ≫ inv (T.route y)) : EdgePathGroup T) = _
  rw [Functor.map_comp, Functor.map_comp, Functor.map_inv, SingleObj.comp_as_mul,
    SingleObj.comp_as_mul, SingleObj.inv_as_inv, holonomy_route, holonomy_route]
  change (1 : EdgePathGroup T) * (holonomy (isCocycle_gen T)).map f * 1 = _
  rw [mul_one, one_mul]

/-- The covering labelled by the generators of the edge-path group is simply connected. -/
theorem simplyConnectedSpace_gen : SimplyConnectedSpace (Voltage (isCocycle_gen T)) := by
  have : Nonempty X := ⟨x₀⟩
  exact simplyConnectedSpace_of_bijective _ (bijective_holonomy_gen T)

/-- Cardinality of the universal cover, expressed in terms of the fundamental group. -/
theorem card_gen : Nat.card (Voltage (isCocycle_gen T)) =
    Nat.card X * Nat.card (FundamentalGroup X x₀) := by
  rw [card, Nat.card_congr (fundamentalGroupMulEquiv T).toEquiv]

/-- The universal cover of a finite poset is finite exactly for finite fundamental group. -/
theorem finite_gen_iff [Finite X] :
    Finite (Voltage (isCocycle_gen T)) ↔ Finite (FundamentalGroup X x₀) := by
  constructor
  · intro h
    exact Finite.of_injective (fun g ↦
      (⟨x₀, fundamentalGroupMulEquiv T g⟩ : Voltage (isCocycle_gen T)))
      (fun _ _ he ↦ (fundamentalGroupMulEquiv T).injective (congrArg coord he))
  · intro h
    have : Finite (EdgePathGroup T) :=
      Finite.of_injective _ (fundamentalGroupMulEquiv T).symm.injective
    infer_instance

end Voltage

end TopologyByExample.FinitePoset.EdgePath
