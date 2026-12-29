/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import Mathlib.Topology.Covering.Quotient
public import TopologyByExample.Slices.FiniteT0.HomologyCertificatesPart01
public import TopologyByExample.Slices.FiniteT0.PromotedCorePart01
import Mathlib.Tactic.Abel
import Mathlib.Tactic.TypeStar

/-!
# Detecting two-cycles in covers of finite orders

An octahedron in the order complex lifts to a regular covering. If a
triangle cocycle on the covering has nonzero evaluation on the octahedron,
the second integral singular homology group is nonzero. To compare a
hypothetical singular filling with order chains, it suffices to work in the
finite subspace containing its compact support and the eight faces.

This argument combines the filling and pairing proofs from `FiniteT0ReflectFilling`
and `FiniteT0TrianglePairing` with the covering lemmas from
`Theorems.OrderDuality.Cover`, `Theorems.OrderDuality.Criterion` and `FiniteT0LiftOctahedron`.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

section Filling

open CategoryTheory Set

universe u

namespace TopologyByExample.OrderHomologyR

variable (R : Type) [CommRing R]

private theorem reflect_boundary {S T : ShortComplex (ModuleCat.{u} R)} (φ : S ⟶ T)
    (h : ShortComplex.QuasiIso φ) (c : S.X₂) (hc : S.g c = 0)
    (hb : φ.τ₂ c ∈ LinearMap.range T.f.hom) : c ∈ LinearMap.range S.f.hom := by
  have := (ShortComplex.quasiIso_iff φ).mp h
  let z := S.moduleCatCyclesIso.inv ⟨c, hc⟩
  have hz : S.iCycles z = c := S.moduleCatCyclesIso_inv_iCycles_apply ⟨c, hc⟩
  have he : S.homologyπ z = 0 := by
    apply (ModuleCat.mono_iff_injective (ShortComplex.homologyMap φ ≫ T.homologyι)).mp
      inferInstance
    rw [map_zero, ← ConcreteCategory.comp_apply, ShortComplex.π_homologyMap_ι]
    simpa only [ConcreteCategory.comp_apply, hz] using
      (T.moduleCat_pOpcycles_eq_zero_iff _).mpr hb
  apply (S.moduleCat_pOpcycles_eq_zero_iff _).mp
  have eq := congrArg (fun a ↦ S.homologyι a) he
  rw [map_zero, ← ConcreteCategory.comp_apply, ShortComplex.homology_π_ι] at eq
  simpa only [ConcreteCategory.comp_apply, hz] using eq

variable {P : Type u} [PartialOrder P] [TopologicalSpace P] [Topology.IsUpperSet P]

private theorem reflect_finite [Finite P] (n : ℕ) (x : ChainSpace R P (n + 2))
    (hx : boundary R P (n + 1) x = 0) (b : ConcreteChain R P (n + 2))
    (hb : concreteBoundary R P (n + 1) b = compareChain R P (n + 1) x) :
    x ∈ LinearMap.range (boundary R P (n + 2)) := by
  have := quasiIso_comparison R P
  have h := (quasiIsoAt_iff' (comparison R P) (n + 2) (n + 1) n (by simp) (by simp)).mp
    inferInstance
  obtain ⟨y, hy⟩ := reflect_boundary R _ h x (by
    change (orderChainComplex R P).d (n + 1) n x = 0
    rwa [orderChainComplex_d]) ⟨b, by
      change (concreteSingularChainComplex R P).d (n + 2) (n + 1) b =
        (comparison R P).f (n + 1) x
      rwa [concreteSingularChainComplex_d_succ, comparison_f]⟩
  refine ⟨y, ?_⟩
  change (orderChainComplex R P).d (n + 2) (n + 1) y = x at hy
  rwa [orderChainComplex_d] at hy

/-- A finite order cycle embedded in a locally finite space bounds there if
singular homology vanishes in its degree. The finite subspace in which we
apply comparison includes both the given cycle and a singular filling. -/
private theorem fill_embedded (hfin : ∀ x : P, ∃ V : Set P, IsOpen V ∧ x ∈ V ∧ V.Finite)
    (n : ℕ) [Subsingleton (SingularHomology R P (n + 1))]
    {A : Type u} [PartialOrder A] [Finite A] (e : A ↪o P)
    (x : ChainSpace R A (n + 2)) (hx : boundary R A (n + 1) x = 0) :
    mapChainSpace R e (n + 2) x ∈ LinearMap.range (boundary R P (n + 2)) := by
  classical
  obtain ⟨b, hb⟩ := FiniteT0.exists_boundary_of_subsingleton R n
    (compareChain R P (n + 1) (mapChainSpace R e (n + 2) x)) (by
      rw [← LinearMap.comp_apply, concreteBoundary_comp_compareChain, LinearMap.comp_apply,
        boundary_mapChainSpace, hx, map_zero, map_zero])
  choose V hVo hxV hVf using hfin
  let K := ⋃ s ∈ b.support, range s
  have hK : IsCompact K :=
    b.support.isCompact_biUnion fun s _ ↦ isCompact_range s.continuous
  obtain ⟨t, ht⟩ := hK.elim_finite_subcover V hVo fun y _ ↦ mem_iUnion.mpr ⟨y, hxV y⟩
  let W := range e ∪ ⋃ y ∈ t, V y
  let : Finite W := ((finite_range e).union
    (t.finite_toSet.biUnion fun y _ ↦ hVf y)).to_subtype
  let f : A ↪o W := e.codRestrict W fun a ↦ Or.inl (mem_range_self a)
  let i := OrderHomology.inclSub W
  let j : C(W, P) := ⟨Subtype.val, continuous_subtypeVal⟩
  obtain ⟨b', hb'⟩ := FiniteT0.exists_chain_subtype R W b fun s hs _ hz ↦
    Or.inr (ht (mem_iUnion₂.mpr ⟨s, hs, hz⟩))
  have hinj : Function.Injective (concreteMapChain R j (n + 1)) :=
    Finsupp.mapDomain_injective fun s s' h ↦ ContinuousMap.ext fun t ↦
      Subtype.val_injective (DFunLike.congr_fun h t)
  have eq : f.trans i = e := by ext; rfl
  obtain ⟨y, hy⟩ := reflect_finite R n (mapChainSpace R f (n + 2) x)
    (by rw [boundary_mapChainSpace, hx, map_zero]) b' (by
      apply hinj
      erw [← LinearMap.comp_apply, ← concreteBoundary_comp_mapChain, LinearMap.comp_apply,
        ← LinearMap.comp_apply (concreteMapChain R j (n + 1)), ← compareChain_naturality R i
          continuous_subtypeVal, LinearMap.comp_apply,
        ← LinearMap.comp_apply (mapChainSpace R i (n + 2)), mapChainSpace_comp, eq]
      exact (congrArg (concreteBoundary R P (n + 1)) hb').trans hb)
  refine ⟨mapChainSpace R i (n + 3) y, ?_⟩
  rw [boundary_mapChainSpace, hy, ← LinearMap.comp_apply, mapChainSpace_comp, eq]

end TopologyByExample.OrderHomologyR

end Filling

section Pairing

open TopologyByExample.FiniteT0.Lefschetz (Chain)

namespace TopologyByExample.OrderHomologyR

variable {P : Type*} [PartialOrder P]

open Classical in
private theorem split_min {n : ℕ} (s : Chain P (n + 1)) :
    ∃ (a : P) (t : Chain P n), s.carrier = insert a t.carrier ∧ ∀ b ∈ t.carrier, a < b := by
  obtain ⟨a, ha⟩ := s.carrier.exists_minimal (Finset.card_pos.mp (by rw [s.card_eq]; omega))
  refine ⟨a, ⟨s.carrier.erase a, s.isChain.mono (Finset.erase_subset _ _),
    by rw [Finset.card_erase_of_mem ha.1, s.card_eq]; rfl⟩,
    (Finset.insert_erase ha.1).symm, ?_⟩
  intro b hb
  obtain ⟨hne, hm⟩ := Finset.mem_erase.mp hb
  exact lt_of_le_of_ne ((s.isChain.total ha.1 hm).elim id (ha.2 hm)) hne.symm

open Classical in
private theorem ordered_triangle (s : Chain P 3) :
    ∃ a b c : P, a < b ∧ b < c ∧ s.carrier = {a, b, c} := by
  obtain ⟨a, t, ha, la⟩ := split_min s
  obtain ⟨b, u, hb, lb⟩ := split_min t
  obtain ⟨c, hc⟩ := Finset.card_eq_one.mp u.card_eq
  exact ⟨a, b, c, la _ (by simp [hb]), lb _ (by simp [hc]), by rw [ha, hb, hc]⟩

open Classical in
private theorem ordered_tetrahedron (s : Chain P 4) :
    ∃ a b c d : P, a < b ∧ b < c ∧ c < d ∧ s.carrier = {a, b, c, d} := by
  obtain ⟨a, t, ha, la⟩ := split_min s
  obtain ⟨b, c, d, bc, cd, ht⟩ := ordered_triangle t
  exact ⟨a, b, c, d, la _ (by simp [ht]), bc, cd, by rw [ha, ht]⟩

open Classical in
private theorem triple_chain {a b c : P} (ab : a < b) (bc : b < c) :
    IsChain (· ≤ ·) (↑({a,b,c} : Finset P) : Set P) := by
  simp only [Finset.coe_insert, Finset.coe_singleton]
  apply IsChain.insert
  · apply IsChain.insert
    · exact Set.Subsingleton.isChain Set.subsingleton_singleton
    · simp [bc.le]
  · simp [ab.le, (ab.trans bc).le]

open Classical in
private theorem triangle_boundary {a b c : P} (ab : a < b) (bc : b < c) :
    boundary ℤ P 2 (vec ℤ 3 {a,b,c}) =
      vec ℤ 2 {b,c} - vec ℤ 2 {a,c} + vec ℤ 2 {a,b} := by
  have ac := ab.trans bc
  rw [boundary_vec ℤ (triple_chain ab bc) (by simp [ab.ne, ac.ne, bc.ne])]
  simp [sign, Finset.filter_insert, Finset.erase_insert_of_ne, ab.ne, ac.ne, bc.ne,
    Finset.filter_singleton, ab, ac, bc, ab.not_gt, ac.not_gt, bc.not_gt, sub_eq_add_neg, add_assoc]

open Classical in
private theorem tetrahedron_boundary (s : Chain P 4) {a b c d : P}
    (ab : a < b) (bc : b < c) (cd : c < d) (hs : s.carrier = {a,b,c,d}) :
    boundary ℤ P 3 (Finsupp.single s 1) =
      vec ℤ 3 {b,c,d} - vec ℤ 3 {a,c,d} + vec ℤ 3 {a,b,d} - vec ℤ 3 {a,b,c} := by
  have ac := ab.trans bc
  have bd := bc.trans cd
  have ad := ac.trans cd
  rw [boundary_single, hs]
  simp [sign, Finset.filter_insert, Finset.erase_insert_of_ne, Finset.filter_singleton,
    ab.ne, ac.ne, ad.ne, bc.ne, bd.ne, cd.ne, ab, ac, ad, bc, bd, cd,
    ab.not_gt, ac.not_gt, ad.not_gt, bc.not_gt, bd.not_gt, cd.not_gt, sub_eq_add_neg, add_assoc]

variable {M : Type*} [AddCommGroup M]

open Classical in
private theorem unique_order {a b c x y z : P} (ab : a < b) (bc : b < c)
    (xy : x < y) (yz : y < z) (eq : ({a,b,c} : Finset P) = {x,y,z}) :
    a = x ∧ b = y ∧ c = z := by
  have h : ∀ t, t = a ∨ t = b ∨ t = c ↔ t = x ∨ t = y ∨ t = z := by
    intro t
    simpa using (show t ∈ ({a,b,c} : Finset P) ↔ t ∈ ({x,y,z} : Finset P) by rw [eq])
  have ha := h a
  have hb := h b
  have hc := h c
  have hx := h x
  have hy := h y
  have hz := h z
  grind

open Classical in
/-- A triangle weight satisfying the alternating face relation annihilates
all boundaries, even when the ambient order is infinite. -/
private theorem triangle_pairing (w : P → P → P → M)
    (hw : ∀ a b c d, a < b → b < c → c < d →
      w b c d - w a c d + w a b d - w a b c = 0) :
    ∃ L : ChainSpace ℤ P 3 →ₗ[ℤ] M,
      (∀ a b c, a < b → b < c → L (vec ℤ 3 {a,b,c}) = w a b c) ∧
      ∀ y, L (boundary ℤ P 3 y) = 0 := by
  choose x y z h using (ordered_triangle (P := P))
  let L := Finsupp.linearCombination ℤ (fun s ↦ w (x s) (y s) (z s))
  have val : ∀ a b c, a < b → b < c → L (vec ℤ 3 {a,b,c}) = w a b c := by
    intro a b c ab bc
    have ac := ab.trans bc
    have ht := triple_chain ab bc
    let s : Chain P 3 := ⟨{a,b,c}, ht, by simp [ab.ne, ac.ne, bc.ne]⟩
    obtain ⟨xy, yz, eq⟩ := h s
    obtain ⟨ea, eb, ec⟩ := unique_order ab bc xy yz eq
    change L (vec ℤ 3 s.carrier) = _
    rw [vec_eq_single]
    simp [L, ea, eb, ec]
  refine ⟨L, val, ?_⟩
  have zero : L ∘ₗ boundary ℤ P 3 = 0 := by
    refine Finsupp.lhom_ext' fun s ↦ LinearMap.ext_ring ?_
    obtain ⟨a,b,c,d,ab,bc,cd,eq⟩ := ordered_tetrahedron s
    change L (boundary ℤ P 3 (Finsupp.single s 1)) = 0
    rw [tetrahedron_boundary s ab bc cd eq, map_sub, map_add, map_sub, val _ _ _ bc cd,
      val _ _ _ (ab.trans bc) cd, val _ _ _ ab (bc.trans cd), val _ _ _ ab bc]
    exact hw a b c d ab bc cd
  exact fun y ↦ DFunLike.congr_fun zero y

universe v

open Classical in
private theorem map_triangle {A B : Type v} [PartialOrder A] [PartialOrder B]
    (e : A ↪o B) {a b c : A} (ab : a < b) (bc : b < c) :
    mapChainSpace ℤ e 3 (vec ℤ 3 {a,b,c}) = vec ℤ 3 {e a,e b,e c} := by
  have ac := ab.trans bc
  have ht := triple_chain ab bc
  rw [mapChainSpace_vec ℤ e ht (by simp [ab.ne, ac.ne, bc.ne])]
  simp

/-- The alternating sum of the eight faces of an octahedron detects
nonvanishing second homology when a cocycle evaluates nontrivially on it. -/
theorem octahedron_obstruction {X : Type v} [PartialOrder X] [TopologicalSpace X]
    [Topology.IsUpperSet X] (hfin : ∀ x : X, ∃ V : Set X, IsOpen V ∧ x ∈ V ∧ V.Finite)
    {A : Type v} [PartialOrder A] [Finite A] (e : A ↪o X)
    (a b c : Bool → A) (ab : ∀ i j, a i < b j) (bc : ∀ j k, b j < c k)
    (w : X → X → X → M) (hw : ∀ p q r s, p < q → q < r → r < s →
      w q r s - w p r s + w p q s - w p q r = 0)
    (v : M) (hv : v ≠ 0)
    (hit : ∀ i j k, w (e (a i)) (e (b j)) (e (c k)) = if i && j && k then v else 0) :
    ¬ Subsingleton (SingularHomology ℤ X 2) := by
  classical
  intro hs
  let t := fun i j k ↦ vec ℤ 3 {a i, b j, c k}
  let z := t true true true - t true true false - t true false true + t true false false -
    t false true true + t false true false + t false false true - t false false false
  have face : ∀ i j k, boundary ℤ A 2 (t i j k) =
      vec ℤ 2 {b j,c k} - vec ℤ 2 {a i,c k} + vec ℤ 2 {a i,b j} :=
    fun i j k ↦ triangle_boundary (ab i j) (bc j k)
  have hz : boundary ℤ A 2 z = 0 := by
    simp only [z, map_sub, map_add, face]
    abel
  obtain ⟨y, hy⟩ := fill_embedded ℤ hfin 1 e z hz
  obtain ⟨L, val, zero⟩ := triangle_pairing w hw
  have wt : ∀ i j k, L (mapChainSpace ℤ e 3 (t i j k)) =
      if i && j && k then v else 0 := by
    intro i j k
    unfold t
    rw [map_triangle e (ab i j) (bc j k),
      val _ _ _ (e.strictMono (ab i j)) (e.strictMono (bc j k)), hit]
  have eq := zero y
  rw [hy] at eq
  change L (mapChainSpace ℤ e 3 z) = 0 at eq
  exact hv (by simpa [z, wt] using eq)

end TopologyByExample.OrderHomologyR

end Pairing

open Set Topology

namespace TopologyByExample.FinitePoset.Octahedral

/-- Finite open neighbourhoods make arbitrary intersections of open sets open. -/
theorem alexandrov_of_finite_open {E : Type*} [TopologicalSpace E]
    (small : ∀ x : E, ∃ V : Set E, IsOpen V ∧ x ∈ V ∧ V.Finite) : AlexandrovDiscrete E where
  isOpen_sInter S hs := by
    apply isOpen_iff_mem_nhds.mpr
    intro x hx
    obtain ⟨V, ho, hv, fin⟩ := small x
    have : Finite V := fin.to_subtype
    have sub : IsOpen ((Subtype.val : V → E) ⁻¹' ⋂₀ S) := by
      rw [Set.preimage_sInter]
      exact isOpen_iInter fun t ↦ isOpen_iInter fun ht ↦
        (hs t ht).preimage continuous_subtypeVal
    have op := ho.isOpenMap_subtypeVal _ sub
    exact Filter.mem_of_superset (op.mem_nhds ⟨⟨x, hv⟩, hx, rfl⟩) (image_preimage_subset _ _)

variable {P Q G : Type*} [PartialOrder P] [PartialOrder Q] {π : P → Q}

/-- The two unique lifting properties for edges. -/
structure OrderCover (π : P → Q) : Prop where
  /-- Projection preserves order. -/
  mono : Monotone π
  /-- Lift from the lower endpoint. -/
  up : ∀ x y, π x ≤ y → ∃! z, x ≤ z ∧ π z = y
  /-- Lift from the upper endpoint. -/
  down : ∀ x y, y ≤ π x → ∃! z, z ≤ x ∧ π z = y

namespace OrderCover

section Topological

variable [TopologicalSpace P] [Topology.IsUpperSet P] [TopologicalSpace Q]
  [Topology.IsUpperSet Q] [Group G] [MulAction G P]

/-- A regular covering induces unique lifts in both order directions. -/
theorem regular (hp : IsQuotientCoveringMap π G) : OrderCover π := by
  have mono : Monotone π := fun _ _ h ↦
    IsUpperSet.specializes_iff_le.mp ((IsUpperSet.specializes_iff_le.mpr h).map hp.continuous)
  have sm (g : G) : Monotone (fun x : P ↦ g • x) := fun _ _ h ↦
    IsUpperSet.specializes_iff_le.mp
      ((IsUpperSet.specializes_iff_le.mpr h).map (hp.continuous_const_smul g))
  have inj (x : P) : InjOn π (Ici x) := by
    obtain ⟨U, hu, disj⟩ := hp.disjoint x
    have sub : Ici x ⊆ U := fun y hy ↦ (IsUpperSet.specializes_iff_le.mpr hy).mem_open
      isOpen_interior (mem_interior_iff_mem_nhds.mpr hu) |> interior_subset
    intro a ha b hb eq
    obtain ⟨g, rfl⟩ := hp.apply_eq_iff_mem_orbit.mp eq
    have hg := disj g ⟨_, ⟨b, sub hb, rfl⟩, sub ha⟩
    simp [hg]
  have up (x : P) (y : Q) (h : π x ≤ y) : ∃! z, x ≤ z ∧ π z = y := by
    have ho : IsOpen (π '' Ici x) := hp.isCoveringMap.isOpenMap _ <|
      IsUpperSet.isOpen_iff_isUpperSet.mpr (IsUpperSet.Ici x)
    obtain ⟨z, hz, eq⟩ := IsUpperSet.isOpen_iff_isUpperSet.mp ho h
      (mem_image_of_mem π (self_mem_Ici))
    exact ⟨z, ⟨hz, eq⟩, fun w hw ↦ inj x hw.1 hz (hw.2.trans eq.symm)⟩
  refine ⟨mono, up, fun x y h ↦ ?_⟩
  obtain ⟨u, rfl⟩ := hp.surjective y
  obtain ⟨v, ⟨hu, hv⟩, _⟩ := up u (π x) h
  obtain ⟨g, rfl⟩ := hp.apply_eq_iff_mem_orbit.mp hv.symm
  refine ⟨g • u, ⟨sm g hu, hp.map_smul g⟩, fun w hw ↦ ?_⟩
  obtain ⟨k, rfl⟩ := hp.apply_eq_iff_mem_orbit.mp hw.2
  have eq := inj (k • u) hw.1 (sm k hu) ((hp.map_smul g).trans (hp.map_smul k).symm)
  exact congrArg (fun a : G ↦ a • u) (hp.isCancelSMul.right_cancel' k g v eq.symm)

end Topological

variable (h : OrderCover π)

include h in
/-- Strict inequalities project to strict inequalities. -/
theorem strict : StrictMono π := by
  intro x y xy
  refine lt_of_le_of_ne (h.mono xy.le) fun eq ↦ xy.ne ?_
  exact (h.up x (π y) (h.mono xy.le)).unique ⟨le_rfl, eq⟩ ⟨xy.le, rfl⟩

/-- The distinguished lift, with an arbitrary value off the star. -/
private def lift (x : P) (y : Q) : P := by
  classical
  exact if u : π x ≤ y then (h.up x y u).exists.choose
    else if d : y ≤ π x then (h.down x y d).exists.choose else x

private theorem lift_up (x : P) (y : Q) (u : π x ≤ y) : x ≤ h.lift x y ∧ π (h.lift x y) = y := by
  rw [lift, dite_eq_left u]
  exact (h.up x y u).exists.choose_spec

private theorem lift_down (x : P) (y : Q) (d : y ≤ π x) : h.lift x y ≤ x ∧ π (h.lift x y) = y := by
  by_cases u : π x ≤ y
  · obtain rfl := d.antisymm u
    have eq := (h.up x (π x) le_rfl).unique (h.lift_up x _ le_rfl) ⟨le_rfl, rfl⟩
    rw [eq]
    exact ⟨le_rfl, rfl⟩
  rw [lift, dite_eq_right u, dite_eq_left d]
  exact (h.down x y d).exists.choose_spec

private theorem lift_proj {x y : P} (rel : x ≤ y ∨ y ≤ x) : h.lift x (π y) = y := by
  rcases rel with u | d
  · exact (h.up x _ (h.mono u)).unique (h.lift_up x _ (h.mono u)) ⟨u, rfl⟩
  · exact (h.down x _ (h.mono d)).unique (h.lift_down x _ (h.mono d)) ⟨d, rfl⟩

private theorem proj_lift {x : P} {y : Q} (rel : π x ≤ y ∨ y ≤ π x) : π (h.lift x y) = y :=
  rel.elim (fun u ↦ (h.lift_up _ _ u).2) fun d ↦ (h.lift_down _ _ d).2

private theorem lift_le {x : P} {a b : Q} (ha : π x ≤ a ∨ a ≤ π x) (hb : π x ≤ b ∨ b ≤ π x)
    (ab : a ≤ b) : h.lift x a ≤ h.lift x b := by
  rcases ha with u | d
  · obtain ⟨z, ⟨hz, eq⟩, _⟩ := h.up (h.lift x a) b ((h.proj_lift (Or.inl u)).le.trans ab)
    rwa [← (h.up x b (u.trans ab)).unique ⟨(h.lift_up x a u).1.trans hz, eq⟩
      (h.lift_up x b (u.trans ab))]
  rcases hb with v | e
  · exact (h.lift_down x a d).1.trans (h.lift_up x b v).1
  obtain ⟨z, ⟨hz, eq⟩, _⟩ := h.down (h.lift x b) a (ab.trans (h.proj_lift (Or.inr e)).ge)
  rwa [← (h.down x a d).unique ⟨hz.trans (h.lift_down x b e).1, eq⟩ (h.lift_down x a d)]

end OrderCover

namespace OrderCover

open OrderHomologyR

/-- Lift the bottom and middle levels below one chosen top vertex.
Either top vertex then lifts above every middle vertex by using the
star of a common bottom vertex. -/
theorem lift_octahedron (h : OrderCover π) (sur : Function.Surjective π)
    (a b c : Bool → Q) (ab : ∀ i j, a i < b j) (bc : ∀ j k, b j < c k) :
    ∃ A B C : Bool → P, (∀ i j, A i < B j) ∧ (∀ j k, B j < C k) ∧
      (∀ i, π (A i) = a i) ∧ (∀ j, π (B j) = b j) ∧ (∀ k, π (C k) = c k) := by
  obtain ⟨x, hx⟩ := sur (c false)
  have ax (i) : a i ≤ π x := hx.symm ▸ ((ab i false).trans (bc false false)).le
  have bx (j) : b j ≤ π x := hx.symm ▸ (bc j false).le
  let A i := h.lift x (a i)
  let B j := h.lift x (b j)
  let C k := h.lift (A false) (c k)
  have pa (i) : π (A i) = a i := h.proj_lift (.inr (ax i))
  have pb (j) : π (B j) = b j := h.proj_lift (.inr (bx j))
  have ac (k) : π (A false) ≤ c k := by rw [pa]; exact ((ab false false).trans (bc false k)).le
  have pc (k) : π (C k) = c k := h.proj_lift (.inl (ac k))
  have u (i j) : A i < B j := by
    refine lt_of_le_of_ne (h.lift_le (.inr (ax i)) (.inr (bx j)) (ab i j).le) ?_
    exact fun eq ↦ (ab i j).ne ((pa i).symm.trans ((congrArg π eq).trans (pb j)))
  refine ⟨A, B, C, u, ?_, pa, pb, pc⟩
  intro j k
  have le := h.lift_le (.inl (h.mono (u false j).le)) (.inl (ac k))
    ((pb j).le.trans (bc j k).le)
  rw [h.lift_proj (.inl (u false j).le)] at le
  exact lt_of_le_of_ne le fun eq ↦ (bc j k).ne ((pb j).symm.trans ((congrArg π eq).trans (pc k)))

/-- A cocycle supported on a single face of the lifted octahedron detects its class. -/
theorem detect [TopologicalSpace P] [Topology.IsUpperSet P]
    (small : ∀ x : P, ∃ V : Set P, IsOpen V ∧ x ∈ V ∧ V.Finite)
    (a b c : Bool → P) (ab : ∀ i j, a i < b j) (bc : ∀ j k, b j < c k)
    (w : P → P → P → ZMod 3) (hw : ∀ p q r s, p < q → q < r → r < s →
      w q r s - w p r s + w p q s - w p q r = 0)
    (hit : ∀ i j k, w (a i) (b j) (c k) = if i && j && k then 1 else 0) :
    ¬ Subsingleton (SingularHomology ℤ P 2) := by
  let W := Set.range a ∪ Set.range b ∪ Set.range c
  have : Finite W := (((Set.finite_range a).union (Set.finite_range b)).union
    (Set.finite_range c)).to_subtype
  exact octahedron_obstruction small (OrderHomology.inclSub W)
    (fun i ↦ ⟨a i, .inl (.inl (Set.mem_range_self i))⟩)
    (fun j ↦ ⟨b j, .inl (.inr (Set.mem_range_self j))⟩)
    (fun k ↦ ⟨c k, .inr (Set.mem_range_self k)⟩)
    ab bc w hw 1 one_ne_zero hit

end OrderCover

end TopologyByExample.FinitePoset.Octahedral
