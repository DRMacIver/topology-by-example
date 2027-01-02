/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.Theorems.HomeomorphismGroupProperties
public import TopologyByExample.Theorems.PolishSpacesProperties
import TopologyByExample.Theorems.TinyBundle043
import TopologyByExample.Theorems.TinyBundle039
import TopologyByExample.Theorems.SparseTwin042
import TopologyByExample.Theorems.CompactOpenTranslates
import TopologyByExample.Theorems.CountableLocalOrder
import TopologyByExample.Theorems.HomeomorphismQuestions
import TopologyByExample.Theorems.Connectedness
import TopologyByExample.Theorems.HomeomorphismGroupBoost
import TopologyByExample.Theorems.TotallySeparatedInversion

/-!
# Removing finitely many points from a Boolean group

If all homeomorphisms of the group have finite displacement range, homeomorphisms
of an open subspace have locally constant displacement. Under a coordinate
realization hypothesis the displacement extends over the deleted points, so each
homeomorphism extends. Removing a single point forces every homeomorphism to fix a
neighbourhood of it. Removing two points allows their exchange by a translation.

This file was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.

Reorganised as a library module by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

noncomputable section

open Set Filter Topology TopologicalSpace Function
namespace TopologyByExample.PeriodicBooleanHoles

open HomeoGroups TopologyByExample.OpenProblems.Solutions.ClopenTranslationSwap

variable {X J F : Type} [TopologicalSpace X] {Y : Set X}

/-- The coordinate topology on an ambient space and countable coordinate
realization in its subspace. -/
public structure Cube (Y : Set X) (φ : X → J → F) : Prop where
  /-- Every neighbourhood contains a cylinder. -/
  cylinder : ∀ {x : X} {U : Set X}, U ∈ 𝓝 x →
    ∃ S : Set J, S.Finite ∧ ∀ y, EqOn (φ y) (φ x) S → y ∈ U
  /-- A finite list of coordinate equalities gives a neighbourhood. -/
  basic : ∀ x (S : Set J), S.Finite → ∀ᶠ y in 𝓝 x, EqOn (φ y) (φ x) S
  /-- Countably many coordinates can be prescribed. -/
  realize : ∀ S : Set J, S.Countable → ∀ z : J → F, ∃ y ∈ Y, EqOn (φ y) z S

variable {φ : X → J → F}

private theorem Cube.dense (c : Cube Y φ) : Dense Y := by
  intro x
  refine mem_closure_iff_nhds.mpr fun U hu ↦ ?_
  obtain ⟨S, hs, sub⟩ := c.cylinder hu
  obtain ⟨y, hy, he⟩ := c.realize S hs.countable (φ x)
  exact ⟨y, sub _ he, hy⟩

private theorem Cube.combine (c : Cube Y φ) {x y : X} {S T : Set J}
    (hs : S.Finite) (ht : T.Finite) (h : EqOn (φ x) (φ y) (S ∩ T)) :
    ∃ z, EqOn (φ z) (φ x) S ∧ EqOn (φ z) (φ y) T := by
  classical
  obtain ⟨z, _, hz⟩ := c.realize (S ∪ T) (hs.countable.union ht.countable)
    fun j ↦ if j ∈ S then φ x j else φ y j
  refine ⟨z, fun j hj ↦ (hz (.inl hj)).trans (ite_eq_left hj), fun j hj ↦ ?_⟩
  rw [hz (.inr hj)]
  dsimp only
  split
  next hj' => exact h ⟨hj', hj⟩
  next => rfl

/-- Alternating two values closer and closer on the coordinates seen so far would
force a discontinuity at a point realizing the resulting countable pattern. -/
private theorem Cube.germ (c : Cube Y φ) {f : X → X}
    (h : ∀ y ∈ Y, ∀ᶠ z in 𝓝 y, f z = f y) (p : X) :
    ∃ v, ∀ᶠ y in 𝓝 p, y ∈ Y → f y = v := by
  classical
  by_contra hn
  have pairs (S : Set J) (hs : S.Finite) :
      ∃ x y, EqOn (φ x) (φ p) S ∧ EqOn (φ y) (φ p) S ∧ f x ≠ f y ∧
        ∃ T : Set J, T.Finite ∧ S ⊆ T ∧
          (∀ z, EqOn (φ z) (φ x) T → f z = f x) ∧
          (∀ z, EqOn (φ z) (φ y) T → f z = f y) := by
    obtain ⟨x, hx, ex⟩ := c.realize S hs.countable (φ p)
    have move : ∃ y ∈ Y, EqOn (φ y) (φ p) S ∧ f x ≠ f y := by
      by_contra! he
      exact hn ⟨f x, (c.basic p S hs).mono fun y hy hy' ↦ (he y hy' hy).symm⟩
    obtain ⟨y, hy, ey, hne⟩ := move
    obtain ⟨A, ha, fa⟩ := c.cylinder (h x hx)
    obtain ⟨B, hb, fb⟩ := c.cylinder (h y hy)
    exact ⟨x, y, ex, ey, hne, S ∪ (A ∪ B), hs.union (ha.union hb), subset_union_left,
      fun z hz ↦ fa z (hz.mono (subset_union_left.trans subset_union_right)),
      fun z hz ↦ fb z (hz.mono (subset_union_right.trans subset_union_right))⟩
  let I := {S : Set J // S.Finite}
  choose x y hx hy hne T ht sub fx fy using fun S : I ↦ pairs S.val S.property
  let step (S : I) : I := ⟨T S, ht S⟩
  let u (n : ℕ) := step^[n] (⟨∅, finite_empty⟩ : I)
  have mon : Monotone (fun n ↦ (u n).val) := monotone_nat_of_le_succ fun n ↦ by
    dsimp only [u]
    rw [iterate_succ_apply']
    exact sub _
  let W := ⋃ n, (u n).val
  obtain ⟨t, hty, he⟩ := c.realize W (countable_iUnion fun n ↦ (u n).property.countable) (φ p)
  obtain ⟨V, hv, hft⟩ := c.cylinder (h t hty)
  have eventually : ∀ᶠ n in atTop, ∀ j ∈ V, j ∈ W → j ∈ (u n).val := by
    refine (eventually_all_finite hv).mpr fun j _ ↦ ?_
    by_cases hj : j ∈ W
    · obtain ⟨n, hn⟩ := mem_iUnion.mp hj
      exact (eventually_ge_atTop n).mono fun m hm _ ↦ mon hm hn
    exact Eventually.of_forall fun _ hm ↦ (hj hm).elim
  obtain ⟨n, hn'⟩ := eventually.exists
  let S := u n
  have agree (a : X) (ha : EqOn (φ a) (φ p) S.val)
      (fa : ∀ z, EqOn (φ z) (φ a) (T S) → f z = f a) : f a = f t := by
    have heq : EqOn (φ a) (φ t) (T S ∩ V) := by
      intro j hj
      have hw : j ∈ W := mem_iUnion.mpr ⟨n + 1, by
        dsimp only [u]
        rw [iterate_succ_apply']
        exact hj.1⟩
      exact (ha (hn' j hj.2 hw)).trans (he hw).symm
    obtain ⟨z, hz, hz'⟩ := c.combine (ht S) hv heq
    exact (fa z hz).symm.trans (hft z hz')
  exact hne S ((agree _ (hx S) (fx S)).trans (agree _ (hy S) (fy S)).symm)

private def lift (e : Y ≃ₜ Y) (x : X) : X := by
  classical
  exact if hx : x ∈ Y then (e ⟨x, hx⟩).val else x

private theorem lift_apply (e : Y ≃ₜ Y) (x : Y) : lift e x.val = (e x).val := by
  simp [lift, x.property]

private theorem lift_cont (e : Y ≃ₜ Y) : ContinuousOn (lift e) Y := by
  rw [continuousOn_iff_continuous_domRestrict]
  exact (continuous_subtypeVal.comp e.continuous).congr fun x ↦ (lift_apply e x).symm

private theorem lift_mem (e : Y ≃ₜ Y) {x : X} (hx : x ∈ Y) : lift e x ∈ Y := by
  rw [show lift e x = _ from lift_apply e ⟨x, hx⟩]
  exact (e ⟨x, hx⟩).property

private theorem lift_inv (e : Y ≃ₜ Y) {x : X} (hx : x ∈ Y) : lift e.symm (lift e x) = x := by
  rw [show lift e x = _ from lift_apply e ⟨x, hx⟩, lift_apply, e.symm_apply_apply]

variable [T2Space X] [ZeroDimensionalSpace X]

private theorem homogeneous [HomogeneousSpace X] (ho : IsOpen Y) : HomogeneousSpace Y := by
  refine ⟨fun a b ↦ ?_⟩
  by_cases h : a = b
  · exact ⟨Homeomorph.refl _, h⟩
  obtain ⟨τ, hτ⟩ := HomogeneousSpace.out a.val b.val
  obtain ⟨P, Q, hP, hQ, haP, hbQ, hPQ⟩ := t2_separation (mt Subtype.ext h)
  obtain ⟨A, hA, haA, hs⟩ := exists_isClopen_mem_of_isOpen
    ((hP.inter ho).inter ((hQ.inter ho).preimage τ.continuous))
    ⟨⟨haP, a.property⟩, show τ a.val ∈ Q ∩ Y by rw [hτ]; exact ⟨hbQ, b.property⟩⟩
  have hd : ∀ z ∈ A, τ z ∉ A := fun z hz hz' ↦
    hPQ.ne_of_mem (hs hz').1.1 (hs hz).2.1 rfl
  let f := clopenSwap τ A hA hd
  have hf (x : X) (hx : x ∉ Y) : f x = x :=
    clopenSwap_apply_of_not_mem τ A hA hd (fun h ↦ hx (hs h).1.2)
      (fun h ↦ hx (by simpa using (show τ (τ.symm x) ∈ Y from (hs h).2.2)))
  have he (x) : x ∈ Y ↔ f x ∈ Y := by
    constructor
    · intro hx
      by_contra hn
      exact hn ((f.injective (hf _ hn)).symm ▸ hx)
    · exact fun h ↦ by_contra fun hn ↦ hn (hf _ hn ▸ h)
  exact ⟨f.subtype he, Subtype.ext ((clopenSwap_apply_of_mem τ A hA hd haA).trans hτ)⟩

private theorem ambient (ho : IsOpen Y) (e : Y ≃ₜ Y) (x : Y) (hne : e x ≠ x) :
    ∃ g : X ≃ₜ X, ∀ᶠ z in 𝓝 x.val, g z = lift e z := by
  obtain ⟨P, Q, hP, hQ, hxP, hyQ, hpq⟩ := t2_separation (mt Subtype.ext (Ne.symm hne))
  obtain ⟨A, ha, hxa, hA⟩ := exists_isClopen_mem_of_isOpen (hP.inter ho) ⟨hxP, x.property⟩
  obtain ⟨B, hb, hyb, hB⟩ := exists_isClopen_mem_of_isOpen (hQ.inter ho) ⟨hyQ, (e x).property⟩
  have sa : A ⊆ Y := hA.trans inter_subset_right
  have sb : B ⊆ Y := hB.trans inter_subset_right
  let U := A ∩ lift e ⁻¹' B
  let V := B ∩ lift e.symm ⁻¹' A
  have hu : IsClopen U := ((lift_cont e).mono sa).preimage_isClopen_of_isClopen ha hb
  have hv : IsClopen V := ((lift_cont e.symm).mono sb).preimage_isClopen_of_isClopen hb ha
  have inv (z : X) (hz : z ∈ V) : lift e (lift e.symm z) = z := lift_inv e.symm (sb hz.1)
  obtain ⟨g, hg⟩ := exists_homeomorph_swap hu hv
    (hpq.mono (fun _ hz ↦ (hA hz.1).1) (fun _ hz ↦ (hB hz.1).1))
    ((lift_cont e).mono (inter_subset_left.trans sa))
    ((lift_cont e.symm).mono (inter_subset_left.trans sb))
    (fun z hz ↦ ⟨hz.2, show lift e.symm (lift e z) ∈ A by rw [lift_inv e (sa hz.1)]; exact hz.1⟩)
    (fun z hz ↦ ⟨hz.2, show lift e (lift e.symm z) ∈ B by rw [inv z hz]; exact hz.1⟩)
    (fun _ hz ↦ lift_inv e (sa hz.1)) inv
  have hx : x.val ∈ U := ⟨hxa, show lift e x.val ∈ B by rw [lift_apply]; exact hyb⟩
  exact ⟨g, mem_of_superset (hu.isOpen.mem_nhds hx) (fun z hz ↦ hg z hz)⟩

variable [AddCommGroup X] [IsTopologicalAddGroup X]

/-- Finite displacement range in the ambient space forces local constancy on any
open subspace with a transitive homeomorphism group. -/
private theorem local_displacement (ho : IsOpen Y) [HomogeneousSpace Y] [Nontrivial Y]
    (hd : ∀ f : X ≃ₜ X, (range fun x ↦ f x - x).Finite) (e : Y ≃ₜ Y) :
    ∀ y ∈ Y, ∀ᶠ z in 𝓝 y, lift e z - z = lift e y - y := by
  have moving (g : Y ≃ₜ Y) (x : Y) (hne : g x ≠ x) :
      ∀ᶠ z in 𝓝 x.val, lift g z - z = lift g x.val - x.val := by
    obtain ⟨f, hf⟩ := ambient ho g x hne
    let d := fun z ↦ f z - z
    have hc : Continuous d := f.continuous.sub continuous_id
    have hop := ((hd f).sdiff (t := {d x.val})).isClosed.isOpen_compl
    have hv : ∀ᶠ z in 𝓝 x.val, d z ∈ (range d \ {d x.val})ᶜ :=
      hc.continuousAt.eventually (hop.mem_nhds fun h ↦ h.2 rfl)
    filter_upwards [hf, hv] with z hz hz'
    rw [← hz, ← hf.self_of_nhds]
    exact by_contra fun h ↦ hz' ⟨mem_range_self _, h⟩
  intro y hy
  let x : Y := ⟨y, hy⟩
  by_cases hn : e x = x
  · obtain ⟨a, ha⟩ := exists_ne x
    obtain ⟨g, hg⟩ := HomogeneousSpace.out x a
    have h₁ := moving (e.trans g) x (by simp [hn, hg, ha])
    have h₂ := moving g x (by simp [hg, ha])
    have h₃ : ∀ᶠ z in 𝓝 y, lift g (lift e z) - lift e z = lift g x.val - x.val := by
      have hv := (lift_cont e).continuousAt (ho.mem_nhds hy)
      have he : lift e y = x.val := (lift_apply e x).trans (congrArg Subtype.val hn)
      unfold ContinuousAt at hv
      rw [he] at hv
      exact hv.eventually h₂
    filter_upwards [h₁, h₃, ho.mem_nhds hy] with z hz hz' hzy
    have comp (a : Y) : lift (e.trans g) a.val = lift g (lift e a.val) := by
      rw [lift_apply, lift_apply, lift_apply]
      rfl
    rw [comp ⟨z, hzy⟩, comp x] at hz
    rw [lift_apply e x, hn] at hz ⊢
    have hu : lift e z = z := sub_right_inj.mp (hz'.trans hz.symm)
    rw [hu, sub_self, show x.val = y from rfl, sub_self]
  · exact moving e x hn

private theorem extend_map (c : Cube Y φ) (ho : IsOpen Y) [HomogeneousSpace Y] [Nontrivial Y]
    (hd : ∀ f : X ≃ₜ X, (range fun x ↦ f x - x).Finite) (e : Y ≃ₜ Y) :
    ∃ g : X → X, Continuous g ∧ ∀ x : Y, g x.val = (e x).val := by
  choose d h using fun p ↦ c.germ (local_displacement ho hd e) p
  have hloc (x : X) : ∀ᶠ z in 𝓝 x, d z = d x := by
    obtain ⟨U, hs, hu, hx⟩ := mem_nhds_iff.mp (h x)
    filter_upwards [hu.mem_nhds hx] with z hz
    obtain ⟨y, ⟨hy, hy'⟩, hyY⟩ := mem_closure_iff_nhds.mp (c.dense z) _
      (inter_mem (hu.mem_nhds hz) (h z))
    exact (hy' hyY).symm.trans (hs hy hyY)
  have hc : Continuous d := continuous_iff_continuousAt.mpr fun x ↦
    continuousAt_const.congr ((hloc x).mono fun _ h ↦ h.symm)
  refine ⟨fun x ↦ x + d x, continuous_id.add hc, fun x ↦ ?_⟩
  dsimp only
  rw [← (h x.val).self_of_nhds x.property, add_sub_cancel, lift_apply]

private theorem extend_homeo (c : Cube Y φ) (ho : IsOpen Y) [HomogeneousSpace Y] [Nontrivial Y]
    (hd : ∀ f : X ≃ₜ X, (range fun x ↦ f x - x).Finite) (e : Y ≃ₜ Y) :
    ∃ g : X ≃ₜ X, ∀ x : Y, g x.val = (e x).val := by
  obtain ⟨f, hf, he⟩ := extend_map c ho hd e
  obtain ⟨g, hg, he'⟩ := extend_map c ho hd e.symm
  have d : DenseRange (Subtype.val : Y → X) := by
    rw [DenseRange, Subtype.range_coe]
    exact c.dense
  have hgf : g ∘ f = id := d.equalizer (hg.comp hf) continuous_id
    (funext fun x ↦ by simp [he, he'])
  have hfg : f ∘ g = id := d.equalizer (hf.comp hg) continuous_id
    (funext fun x ↦ by simp [he, he'])
  exact ⟨⟨⟨f, g, fun x ↦ congrFun hgf x, fun x ↦ congrFun hfg x⟩, hf, hg⟩, he⟩

private theorem torsion [TorsionHomeomorphismGroup X] (c : Cube Y φ) (ho : IsOpen Y)
    [HomogeneousSpace Y] [Nontrivial Y]
    (hd : ∀ f : X ≃ₜ X, (range fun x ↦ f x - x).Finite) : TorsionHomeomorphismGroup Y := by
  refine ⟨fun e ↦ ?_⟩
  obtain ⟨g, he⟩ := extend_homeo c ho hd e
  obtain ⟨n, hn, hg⟩ := TorsionHomeomorphismGroup.out g
  refine ⟨n, hn, funext fun y ↦ Subtype.ext ?_⟩
  have hi : Semiconj Subtype.val e g := fun z ↦ (he z).symm
  exact ((hi.iterate_right n) y).trans (congrFun hg _)

private theorem germ_at (c : Cube Y φ) (ho : IsOpen Y) [HomogeneousSpace Y] [Nontrivial Y]
    (hd : ∀ f : X ≃ₜ X, (range fun x ↦ f x - x).Finite) (e : Y ≃ₜ Y)
    {p : X} (hp : p ∉ Y) :
    ∃ q ∉ Y, ∀ᶠ z in 𝓝 p, lift e z - z = q - p ∨ z ∉ Y := by
  obtain ⟨g, he⟩ := extend_homeo c ho hd e
  refine ⟨g p, ?_, ?_⟩
  · intro h
    obtain ⟨z, hz⟩ := e.surjective ⟨g p, h⟩
    have hh : g z.val = g p := (he z).trans (congrArg Subtype.val hz)
    exact hp (g.injective hh ▸ z.property)
  · let d := fun z ↦ g z - z
    have hc : Continuous d := g.continuous.sub continuous_id
    have hop := ((hd g).sdiff (t := {d p})).isClosed.isOpen_compl
    have hv : ∀ᶠ z in 𝓝 p, d z ∈ (range d \ {d p})ᶜ :=
      hc.continuousAt.eventually (hop.mem_nhds fun h ↦ h.2 rfl)
    filter_upwards [hv] with z hz
    by_cases hy : z ∈ Y
    · left
      have hh : lift e z = g z := (lift_apply e ⟨z, hy⟩).trans (he _).symm
      rw [hh]
      exact by_contra fun h ↦ hz ⟨mem_range_self _, h⟩
    exact .inr hy

private theorem no_group (c : Cube Y φ) (ho : IsOpen Y) (hf : Yᶜ.Finite)
    (hn : Yᶜ.Nonempty) [HomogeneousSpace Y] [Infinite Y]
    (hd : ∀ f : X ≃ₜ X, (range fun x ↦ f x - x).Finite) : ¬AdmitsTopologicalGroupStructure Y := by
  intro _
  obtain ⟨gr, tg⟩ := AdmitsTopologicalGroupStructure.out (X := Y)
  obtain ⟨p, hp⟩ := hn
  choose q hq h using fun a : Y ↦ germ_at c ho hd (Homeomorph.mulLeft a) hp
  have hqi : Injective q := by
    intro a b hab
    obtain ⟨z, ⟨ha, hb⟩, hz⟩ := mem_closure_iff_nhds.mp (c.dense p) _ (inter_mem (h a) (h b))
    have he := (ha.resolve_right (not_not.mpr hz)).trans ((congrArg (· - p) hab).trans
      (hb.resolve_right (not_not.mpr hz)).symm)
    have hz' := sub_left_inj.mp he
    let y : Y := ⟨z, hz⟩
    have he' : a * y = b * y := Subtype.ext
      ((lift_apply (Homeomorph.mulLeft a) y).symm.trans
        (hz'.trans (lift_apply (Homeomorph.mulLeft b) y)))
    exact mul_right_cancel he'
  have : Finite (↥Yᶜ) := hf.to_subtype
  have : Finite Y := Finite.of_injective (fun a ↦ (⟨q a, hq a⟩ : ↥Yᶜ))
    fun _ _ he ↦ hqi (congrArg Subtype.val he)
  exact _root_.not_finite Y

private theorem fixed (c : Cube Y φ) (ho : IsOpen Y)
    [HomogeneousSpace Y] [Nontrivial Y]
    (hd : ∀ f : X ≃ₜ X, (range fun x ↦ f x - x).Finite)
    {p : X} (hp : Yᶜ = {p}) : HomeomorphismFixedPointProperty Y := by
  refine ⟨fun e ↦ ?_⟩
  have hy : p ∈ Yᶜ := hp.symm ▸ mem_singleton _
  obtain ⟨q, hq, he⟩ := germ_at c ho hd e hy
  obtain ⟨z, hz, hz'⟩ := mem_closure_iff_nhds.mp (c.dense p) _ he
  have hqp : q ∈ Yᶜ := hq
  rw [hp, mem_singleton_iff] at hqp
  have hl := hz.resolve_right (not_not.mpr hz')
  rw [hqp, sub_self, sub_eq_zero] at hl
  exact ⟨⟨z, hz'⟩, Subtype.ext ((lift_apply e ⟨z, hz'⟩).symm.trans hl)⟩

omit [T2Space X] [ZeroDimensionalSpace X] in
private theorem exchange (ht : ∀ x : X, x + x = 0) {p q : X} (hne : p ≠ q)
    (hp : Yᶜ = {p, q}) : ¬HomeomorphismFixedPointProperty Y := by
  intro _
  let g := Homeomorph.addRight (q - p)
  have h₁ : g p = q := add_sub_cancel _ _
  have h₂ : g q = p := by
    change q + (q - p) = p
    rw [← add_sub_assoc, ht, zero_sub, neg_eq_of_add_eq_zero_right (ht p)]
  have h (z) : z ∈ Y ↔ g z ∈ Y := by
    have aux : z ∈ Yᶜ ↔ g z ∈ Yᶜ := by
      rw [hp]
      simp only [mem_insert_iff, mem_singleton_iff]
      exact ⟨fun he ↦ he.elim (fun e ↦ .inr (e ▸ h₁)) (fun e ↦ .inl (e ▸ h₂)),
        fun he ↦ he.elim (fun e ↦ .inr (g.injective (e.trans h₂.symm)))
          (fun e ↦ .inl (g.injective (e.trans h₁.symm)))⟩
    exact not_iff_not.mp aux
  obtain ⟨x, hx⟩ := HomeomorphismFixedPointProperty.out (g.subtype h)
  have he : x.val + (q - p) = x.val := congrArg Subtype.val hx
  exact hne (sub_eq_zero.mp (add_eq_left.mp he)).symm

/-- Finite deletions retain the local homogeneity and periodicity of the ambient group.
The number of missing points controls the fixed-point property. -/
public structure Profile (Y : Set X) : Prop where
  /-- The subspace is uncountable. -/
  large : Uncountable Y
  /-- Displacements still range over a finite subset of the group. -/
  disp : ∀ e : Y ≃ₜ Y, (range fun y ↦ (e y).val - y.val).Finite
  /-- The action is doubly transitive. -/
  two : StronglyTwoHomogeneousSpace Y
  /-- All homeomorphisms are periodic. -/
  periodic : TorsionHomeomorphismGroup Y
  /-- Compactness fails. -/
  noncompact : ¬CompactSpace Y
  /-- There is a nontrivial clopen cut. -/
  disconnected : ¬PreconnectedSpace Y
  /-- Metrizability fails. -/
  nonmetric : ¬MetrizableSpace Y
  /-- The homeomorphism group is uncountable. -/
  uncountable : ¬CountableHomeomorphismGroup Y
  /-- The compact-open topology fails to give a group topology. -/
  nocog : ¬CompactOpenHomeoGroup Y
  /-- Local movements can be supported in arbitrary open neighbourhoods. -/
  slh : StronglyLocallyHomogeneousSpace Y
  /-- Countable dense homogeneity holds precisely in the nonseparable case. -/
  cdh : CountableDenseHomogeneousSpace Y ↔ ¬SeparableSpace X
  /-- No group structure is compatible with the topology. -/
  nogroup : ¬AdmitsTopologicalGroupStructure Y
  /-- One point deleted. -/
  one : ∀ p, Yᶜ = {p} → HomeomorphismFixedPointProperty Y
  /-- Two points deleted. -/
  pair : ∀ p q, p ≠ q → Yᶜ = {p, q} → ¬HomeomorphismFixedPointProperty Y

variable [Uncountable X] [HomogeneousSpace X] [TorsionHomeomorphismGroup X]
  [AdmitsTopologicalGroupStructure X]

/-- Profile of an open subspace obtained by finite nonempty deletion in a Boolean group. -/
public theorem profile (c : Cube Y φ) (hf : Yᶜ.Finite) (hn : Yᶜ.Nonempty)
    (ht : ∀ x : X, x + x = 0) (hnc : ¬CompactSpace X)
    (hd : ∀ f : X ≃ₜ X, (range fun x ↦ f x - x).Finite) : Profile Y := by
  have ho : IsOpen Y := isClosed_compl_iff.mp hf.isClosed
  have : Uncountable Y := by
    by_contra! hc
    have h := (Set.countable_coe_iff.mp hc).union hf.countable
    rw [union_compl_self, countable_univ_iff] at h
    exact _root_.not_countable h
  have : HomogeneousSpace Y := homogeneous ho
  have : TorsionHomeomorphismGroup Y := torsion c ho hd
  have : OpenOrbitsSpace Y := homogeneous_openOrbits
  have : ZeroDimensionalSpace Y := zeroDimensionalSpace_of_isInducing IsInducing.subtypeVal
  have : StronglyLocallyHomogeneousSpace Y := openOrbits_zeroDimensional_slh
  have nl : ¬LocallyCompactSpace X :=
    fun _ ↦ hnc
      compactSpace_of_admitsTopologicalGroupStructure_locallyCompact_zeroDimensional_torsion
  have nl' : ¬LocallyCompactSpace Y := by
    intro _
    have : NowhereLocallyCompactSpace X :=
      PolishSpaces.homogeneous_t2_not_locallyCompact_nowhereLocallyCompact nl
    let x := Classical.arbitrary Y
    obtain ⟨K, hk, hm⟩ := exists_compact_mem_nhds x
    have hu := mem_interior_iff_mem_nhds.mpr (ho.isOpenMap_subtypeVal.image_mem_nhds hm)
    rw [NowhereLocallyCompactSpace.out _ (hk.image continuous_subtypeVal)] at hu
    exact hu
  have hnf : ¬Finite Y := not_finite_iff_infinite.mpr inferInstance
  refine ⟨inferInstance, ?_, stronglyTwoHomogeneous_of_totallySeparated, inferInstance,
    fun _ ↦ nl' inferInstance, ?_,
    fun _ ↦ hnf finite_of_firstCountable_slh_torsion,
    fun _ ↦ _root_.not_countable (α := Y) homogeneous_countableHomeo_countable,
    fun _ ↦ nl' locallyCompact_of_totallySeparated_homogeneous_compactOpenHomeoGroup,
    inferInstance, ?_, no_group c ho hf hn hd, fun _ ↦ fixed c ho hd, fun _ _ ↦ exchange ht⟩
  · intro e
    obtain ⟨g, hg⟩ := extend_homeo c ho hd e
    exact (hd g).subset (range_subset_iff.mpr fun y ↦ ⟨y.val, by simp [hg]⟩)
  · intro _
    have : Subsingleton Y := subsingleton_of_preconnected_totallyDisconnected
    exact hnf inferInstance
  · constructor
    · intro _ _
      have : SeparableSpace Y := ho.isOpenEmbedding_subtypeVal.separableSpace
      have : DiscreteTopology Y := separable_t1_cdh_torsion_discrete
      exact hnf discrete_torsionHomeo_finite
    · intro hs
      refine ⟨fun D _ hc hD _ _ ↦ ?_⟩
      have d : DenseRange (Subtype.val : Y → X) := by
        rw [DenseRange, Subtype.range_coe]
        exact c.dense
      exact (hs ⟨_, hc.image Subtype.val, d.dense_image continuous_subtypeVal hD⟩).elim

end TopologyByExample.PeriodicBooleanHoles
