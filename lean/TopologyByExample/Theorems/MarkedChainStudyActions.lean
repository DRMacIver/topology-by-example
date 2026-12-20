/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.CyclicDiskCosets
import all TopologyByExample.Theorems.CyclicDiskCosets
import all TopologyByExample.Theorems.CyclicDiskSigns

/-!
# Polygon actions through a finite quotient

A cyclic group of prime order which lifts from a finite quotient acts
on copies of the quotient coset set. The number of fixed coordinates
determines the degrees where the resulting torsion classes occur.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

namespace TopologyByExample.CWComplexes.CyclicChains.Disk

universe u

variable {G Q I H : Type u} [Group G] [Group Q]

private theorem action_eq_of_labels [Fintype I] [LinearOrder I] [MulAction G I]
    [CommGroup H] (r : Rotation G I H) {g h : G}
    (he : ∀ i : I, g • i = h • i) (hr : ∀ i, r.val g i = r.val h i) :
    r.action g = r.action h := by
  have ha (x : I → Cell H) : r.act g x = r.act h x := by
    funext i
    obtain ⟨j, rfl⟩ := (MulAction.toPerm g).surjective i
    change r.act g x (g • j) = r.act h x (g • j)
    rw [r.act_smul, he, r.act_smul, hr]
  unfold Rotation.action
  simp only [koszul, pairSign, factor, he, ha]

/-- Number of left cosets of a subgroup that are fixed under its own left action. -/
noncomputable def fixedCosetCount (H : Subgroup Q) : ℕ :=
  Nat.card {a : Q ⧸ H // ∀ t : H, t.val • a = a}

/-- The identity coset is fixed. -/
theorem fixedCosetCount_pos [Finite Q] (H : Subgroup Q) : 0 < fixedCosetCount H := by
  have : Nonempty {a : Q ⧸ H // ∀ t : H, t.val • a = a} := by
    refine ⟨⟨(1 : Q), fun t ↦ ?_⟩⟩
    change (↑(t.val * (1 : Q)) : Q ⧸ H) = ↑(1 : Q)
    symm
    exact QuotientGroup.eq.mpr (by rw [inv_one, one_mul, mul_one]; exact t.property)
  exact Nat.card_pos

/-- A lift of a subgroup of prime order gives a polygon action through the
quotient with precisely the prescribed number of fixed coordinates. -/
theorem prime_action [Finite Q] (φ : G →* Q) (K : Subgroup Q)
    (hp : (Nat.card K).Prime) (ι : K →* G) (hi : ∀ t, φ (ι t) = t.val)
    (m : ℕ) :
    ∃ (_ : CommGroup K) (I : Type u) (_ : Fintype I) (_ : LinearOrder I)
      (_ : MulAction G I) (T : FixedData G I K), T.top = fixedCosetCount K * m * 2 ∧
        ∀ g h, φ g = φ h → T.rot.action g = T.rot.action h := by
  classical
  have : Fact (Nat.card K).Prime := ⟨hp⟩
  have : IsCyclic K := isCyclic_of_prime_card (p := Nat.card K) rfl
  let : CommGroup K := IsCyclic.commGroup
  let := Fintype.ofFinite (Q ⧸ K)
  let I := (Q ⧸ K) × Fin m
  let := Fintype.ofFinite I
  let := Fintype.ofFinite K
  let : LinearOrder I := LinearOrder.lift' (Fintype.equivFin I) (Fintype.equivFin I).injective
  let : MulAction G I := {
    smul g i := (φ g • i.1, i.2)
    one_smul i := Prod.ext (by change φ 1 • i.1 = i.1; rw [map_one, one_smul]) rfl
    mul_smul g h i := Prod.ext (by
      change φ (g * h) • i.1 = φ g • φ h • i.1
      rw [map_mul, mul_smul]) rfl }
  choose s hs using (QuotientGroup.mk_surjective (s := K))
  let b (i : I) := s i.1
  have hb (g : G) (i : I) : (b (g • i))⁻¹ * (φ g * b i) ∈ K := by
    apply QuotientGroup.eq.mp
    change (s (φ g • i.1) : Q ⧸ K) = φ g • (s i.1 : Q ⧸ K)
    rw [hs, hs]
  let r : Rotation G I K := {
    val g i := ⟨_, hb g i⟩
    one i := Subtype.ext (by
      change (b ((1 : G) • i))⁻¹ * (φ 1 * b i) = (1 : Q)
      rw [one_smul, map_one, one_mul, inv_mul_cancel])
    mul g h i := Subtype.ext (by
      change (b ((g * h) • i))⁻¹ * (φ (g * h) * b i) =
        (b (g • h • i))⁻¹ * (φ g * b (h • i)) * ((b (h • i))⁻¹ * (φ h * b i))
      rw [map_mul, mul_smul]
      group) }
  let J₀ := Finset.univ.filter fun c : Q ⧸ K ↦ ∀ t : K, t.val • c = c
  let J : Finset I := J₀ ×ˢ Finset.univ
  have hj (i : I) : i ∈ J ↔ ∀ t, ι t • i = i := by
    have mem : i ∈ J ↔ ∀ t : K, t.val • i.1 = i.1 := by
      exact Finset.mem_product.trans ((and_iff_left (Finset.mem_univ _)).trans
        (Finset.mem_filter.trans (and_iff_right (Finset.mem_univ _))))
    rw [mem]
    constructor
    · exact fun h t ↦ Prod.ext (by change φ (ι t) • i.1 = i.1; rw [hi, h]) rfl
    · intro h t
      rw [← hi]
      exact congrArg Prod.fst (h t)
  obtain ⟨a, ha⟩ := choose_base r ι hp J hj
  have : Nontrivial K := Fintype.one_lt_card_iff_nontrivial.mp
    (by rw [← Nat.card_eq_fintype_card]; exact hp.one_lt)
  obtain ⟨t, ht⟩ := exists_ne (1 : K)
  have hfree (i : I) (h : i ∈ J) (w : K) (he : r.val (ι w) i = 1) : w = 1 := by
    have eq : (b (ι w • i))⁻¹ * (φ (ι w) * b i) = 1 := congrArg Subtype.val he
    rw [(hj i).mp h w, hi, inv_mul_eq_one] at eq
    exact Subtype.ext (mul_right_cancel (eq.symm.trans (one_mul _).symm))
  refine ⟨inferInstance, I, inferInstance, inferInstance, inferInstance,
    ⟨ι, t, fun _ ↦ mem_powers_of_prime_card rfl ht, r, J, a, fun i h ↦ (hj i).mp h, hfree, ha⟩,
    ?_, fun g h e ↦ ?_⟩
  · have hj₀ : J₀.card = fixedCosetCount K := by
      rw [fixedCosetCount, Nat.card_eq_fintype_card, Fintype.card_subtype]
    change J.card * 2 = _
    rw [Finset.card_product, hj₀, Finset.card_univ, Fintype.card_fin]
  have hs' (i : I) : g • i = h • i := Prod.ext (congrArg (· • i.1) e) rfl
  apply action_eq_of_labels r hs'
  intro i
  apply Subtype.ext
  change (b (g • i))⁻¹ * (φ g * b i) = (b (h • i))⁻¹ * (φ h * b i)
  rw [hs', e]

/-- A cyclic retract acts on a product without permuting the factors. -/
theorem retract_action [CommGroup H] (ι : H →* G) (φ : G →* H) (hi : ∀ t, φ (ι t) = t)
    (a : H) (ha : ∀ t : H, t ∈ Submonoid.powers a) (m : ℕ) :
    ∃ (I : Type u) (_ : Fintype I) (_ : LinearOrder I) (_ : MulAction G I)
      (T : FixedData G I H), T.top = m * 2 ∧
        ∀ g h, φ g = φ h → T.rot.action g = T.rot.action h := by
  let I := ULift.{u} (Fin m)
  let : MulAction G I := {
    smul := fun _ i ↦ i
    one_smul := fun _ ↦ rfl
    mul_smul := fun _ _ _ ↦ rfl }
  let r : Rotation G I H :=
    ⟨fun g _ ↦ φ g, fun _ ↦ map_one φ, fun g h _ ↦ map_mul φ g h⟩
  refine ⟨I, inferInstance, inferInstance, inferInstance,
    ⟨ι, a, ha, r, Finset.univ, fun _ ↦ 1, fun _ _ _ ↦ rfl,
      fun _ _ t e ↦ (hi t).symm.trans e, fun i e ↦ (e (Finset.mem_univ i)).elim⟩, ?_,
    fun _ _ e ↦ action_eq_of_labels r (fun _ ↦ rfl) (fun _ ↦ e)⟩
  change (Finset.univ : Finset I).card * 2 = _
  rw [Finset.card_univ, Fintype.card_ulift, Fintype.card_fin]

end TopologyByExample.CWComplexes.CyclicChains.Disk
