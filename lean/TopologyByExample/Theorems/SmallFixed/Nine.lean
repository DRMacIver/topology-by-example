/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Slices.FiniteT0.BundlePart11
public import TopologyByExample.Theorems.SmallFixed.Cones

/-!
# The order complex at nine points

Up to reversing the order there is a precise arrangement of the
comparisons with the extrema. A weak-point deletion now proves that
the order complex is contractible.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.FinitePoset.SmallFixed

/-! ## The incidence pattern of a nine-point fixed-point core

Up to reversing the order, no minimum sees the whole middle layer,
and exactly one maximum does. There is a middle point below all
maxima. The unique minimum missing it is the weak point to delete.
-/

section

open Set Function

variable {P : Type*} [PartialOrder P] {a b x y z u : P}

/-- Three distinguished points in a nine-point core. On the lower side
no point sees all three middle points. On the upper side precisely one
does, and the central middle point lies below every maximum. -/
structure Pattern (a z b : P) : Prop where
  mid : z ∈ body P
  min : IsMin a
  max : IsMax b
  miss : ¬ a ≤ z
  base : ∀ i, IsMin i → ¬ ∀ v ∈ body P, i ≤ v
  top : ∀ v ∈ body P, v ≤ b
  unique : ∀ j, IsMax j → (∀ v ∈ body P, v ≤ j) → j = b
  all : ∀ j, IsMax j → z ≤ j

variable [Finite P]

theorem Triple.no_both (t : Triple x y z) (s : Layered P)
    (hl : (mins P).ncard = 3) (hh : (maxes P).ncard = 3) :
    ¬ (low x y z).Nonempty ∨ ¬ (high x y z).Nonempty := by
  by_contra! hn
  obtain ⟨u, hu, h₁⟩ := t.covers_point s hl hn.1
  obtain ⟨v, hv, h₂⟩ := t.dual.covers_point s.dual hh hn.2
  have hv' : v ∈ body P := ⟨hv.2, hv.1⟩
  obtain ⟨w, hw, hne, he⟩ :
      ∃ w ∈ body P, u ≠ w ∧ (u = v ∨ w = v) := by
    rcases eq_or_ne u v with e|e
    · obtain ⟨w, hw, hn⟩ := (one_lt_ncard_iff_nontrivial.mp
        (t.card.symm ▸ (by decide : 1 < 3))).exists_ne u
      exact ⟨w, hw, hn.symm, .inl e⟩
    exact ⟨v, hv', e, .inr rfl⟩
  apply s.no_square t.card.le hne
  · exact (s.two_lower hw.1).mono fun i hi ↦ ⟨⟨hi.1, h₁ i hi.1⟩, hi⟩
  rcases he with e|e
  · exact (s.two_higher hw.2).mono fun j hj ↦ ⟨⟨hj.1, e.le.trans (h₂ j hj.1)⟩, hj⟩
  exact (s.two_higher hu.2).mono fun j hj ↦ ⟨hj, hj.1, e.le.trans (h₂ j hj.1)⟩

theorem Triple.pattern (t : Triple x y z) (s : Layered P)
    (hl : (mins P).ncard = 3) (hh : (maxes P).ncard = 3) (hn : ¬ (low x y z).Nonempty) :
    ∃ a u b : P, Pattern a u b := by
  have q := s.shared hl t.card
  obtain ⟨⟨b, hb⟩, hsub⟩ := t.high_unique s q hn
  obtain ⟨u, hu, hall⟩ := t.dual.covers_point s.dual hh ⟨b, hb⟩
  have hu' : u ∈ body P := ⟨hu.2, hu.1⟩
  have no (a : P) (ha : IsMin a) : ¬ ∀ v ∈ body P, a ≤ v :=
    fun he ↦ hn ⟨a, ha, he _ t.left, he _ t.mid, he _ t.right⟩
  have miss : ∃ a : P, IsMin a ∧ ¬ a ≤ OrderDual.ofDual u := by
    by_contra! hc
    obtain ⟨v, hv, he⟩ := (one_lt_ncard_iff_nontrivial.mp
      (t.card.symm ▸ (by decide : 1 < 3))).exists_ne u
    obtain ⟨w, tw⟩ := Triple.exists_third t.card hu' hv he.symm
    obtain ⟨a, ha, ha'⟩ := q.left _ hv _ tw.right
    apply no a ha.1
    intro i hi
    exact (tw.cover i hi).elim (fun k ↦ (hc a ha.1).trans k.ge)
      fun e ↦ e.elim (fun k ↦ ha.2.trans k.ge) (fun k ↦ ha'.2.trans k.ge)
  obtain ⟨a, ha, hm⟩ := miss
  refine ⟨a, u, b, hu', ha, hb.1, hm, no, fun _ hv ↦ t.higher_ends hb hv, ?_, hall⟩
  exact fun j hj hj' ↦ hsub ⟨hj, hj' _ t.left, hj' _ t.mid, hj' _ t.right⟩ hb

theorem Core.pattern (s : Core P) (hc : Nat.card P ≤ 9) :
    (∃ a u b : P, Pattern a u b) ∨ (∃ a u b : Pᵒᵈ, Pattern a u b) := by
  obtain ⟨hl, hh, hm⟩ := s.equal_sizes hc
  obtain ⟨x, y, z, t⟩ := Triple.exists_of_card hm
  have hs := s.layered (by omega)
  rcases t.no_both hs hl hh with hn|hn
  · exact Or.inl (t.pattern hs hl hh hn)
  exact Or.inr (t.dual.pattern hs.dual hh hl hn)

namespace Pattern

variable (t : Pattern a z b) (s : Layered P) (hm : (body P).ncard = 3)
include t s hm

theorem between (hx : x ∈ body P) (hn : x ≠ z) : a < x := by
  obtain ⟨y, r⟩ := Triple.exists_third hm hx t.mid hn
  have h := (r.lower_choice s t.min).resolve_right t.miss
  exact h.lt_of_ne fun e ↦ hx.1 (e ▸ t.min)

omit s in
theorem unique_upper (hx : x ∈ body P) (h₁ : x ≠ z)
    (hy : y ∈ body P) (h₂ : y ≠ z) {i : P} (hi : IsMax i)
    (hx' : x ≤ i) (hy' : y ≤ i) (hne : i ≠ b) : x = y := by
  by_contra he
  have r := Triple.of_card hm hx hy t.mid he h₁ h₂
  exact hne (t.unique i hi fun v hv ↦
    r.higher_ends (show i ∈ high x y z from ⟨hi, hx', hy', t.all i hi⟩) hv)

theorem two_lower (hl : (mins P).ncard = 3) (hx : x ∈ body P) (hne : x ≠ z) :
    (lower x).ncard = 2 := by
  obtain ⟨y, r⟩ := Triple.exists_third hm hx t.mid hne
  obtain ⟨l, hy, hz⟩ := s.shared_lower hl _ r.right _ t.mid
  have hn : ¬ l ≤ x := fun e ↦ t.base l hy.1 fun _ hu ↦
    r.lower_ends (show l ∈ low x z y from ⟨hy.1, e, hz.2, hy.2⟩) hu
  rw [s.omitted_min hl hx hy.1 hn,
    ncard_sdiff_singleton_of_mem (show l ∈ mins P from hy.1), hl]

end Pattern

end

/-! ## Simultaneously lowering points into a cone

If every point incomparable to a fixed vertex can be moved down to its
greatest strict predecessor comparable to that vertex, the order complex
is contractible. No choice of deletion sequence is needed.
-/

section

open Set Function

open Topology McCord McCord.Realization

variable {P : Type*} [PartialOrder P]

/-- A simultaneous downward move with image comparable to the centre. -/
def Lowers (c : P) (f : P → P) : Prop :=
  Monotone f ∧ (∀ x, f x ≤ x) ∧ ∀ x, f x ≤ c ∨ c ≤ f x

theorem Lowers.contractible {c : P} {f : P → P} (h : Lowers c f) :
    ContractibleSpace (WithUpperSet P) := by
  classical
  let g (x : P) := if f x ≤ c then c else f x
  have le_g (x : P) : f x ≤ g x := by
    dsimp only [g]
    split
    · assumption
    exact le_rfl
  have ge_c (x : P) : c ≤ g x := by
    dsimp only [g]
    split
    · exact le_rfl
    exact (h.2.2 x).resolve_left (by assumption)
  have gm : Monotone g := by
    intro x y e
    by_cases hx : f x ≤ c
    · exact (show g x = c from ite_eq_left hx).le.trans (ge_c y)
    exact (show g x = f x from ite_eq_right hx).le.trans ((h.1 e).trans (le_g y))
  let F : C(WithUpperSet P, WithUpperSet P) :=
    ⟨fun x ↦ WithUpperSet.toUpperSet (f (WithUpperSet.ofUpperSet x)),
      Topology.IsUpperSet.monotone_iff_continuous.mp (fun _ _ e ↦ h.1 e)⟩
  let G : C(WithUpperSet P, WithUpperSet P) :=
    ⟨fun x ↦ WithUpperSet.toUpperSet (g (WithUpperSet.ofUpperSet x)),
      Topology.IsUpperSet.monotone_iff_continuous.mp (fun _ _ e ↦ gm e)⟩
  let b := WithUpperSet.toUpperSet c
  have h₁ := homotopicRel_of_le (f := F) (g := ContinuousMap.id _) fun x ↦
    h.2.1 (WithUpperSet.ofUpperSet x)
  have h₂ := homotopicRel_of_le (f := F) (g := G) fun x ↦ le_g (WithUpperSet.ofUpperSet x)
  have h₃ := homotopicRel_of_le (f := ContinuousMap.const _ b) (g := G) fun x ↦
    ge_c (WithUpperSet.ofUpperSet x)
  exact (contractible_iff_id_nullhomotopic _).mpr
    ⟨b, h₁.homotopic.trans (h₂.homotopic.symm.trans h₃.homotopic)⟩

/-- It suffices that every incomparable point has a greatest strict predecessor
which is below the centre. -/
theorem lower_into_cone [Finite P] {S : Set P} {c : P} (hc : c ∈ S)
    (step : ∀ x ∈ S, ¬ x ≤ c → ¬ c ≤ x →
      ∃ y ∈ S, y ≤ c ∧ y < x ∧ ∀ z ∈ S, z < x → z ≤ y) :
    ContractibleSpace (OfFinite S) := by
  let b : S := ⟨c, hc⟩
  have pick (x : S) : ∃ y : S, y ≤ x ∧ (y ≤ b ∨ b ≤ y) ∧ ∀ z, z < x → z ≤ y := by
    by_cases h : x ≤ b ∨ b ≤ x
    · exact ⟨x, le_rfl, h, fun _ e ↦ e.le⟩
    obtain ⟨y, hy, hl, ht, h'⟩ := step x x.property
      (fun e ↦ h (Or.inl e)) (fun e ↦ h (Or.inr e))
    exact ⟨⟨y, hy⟩, ht.le, Or.inl hl, fun z e ↦ h' _ z.property e⟩
  choose f hf using pick
  have h : Lowers b f := by
    refine ⟨?_, fun x ↦ (hf x).1, fun x ↦ (hf x).2.1⟩
    intro x y e
    rcases e.eq_or_lt with rfl|h
    · exact le_rfl
    exact (hf x).1.trans ((hf y).2.2 _ h)
  let : Fintype S := Fintype.ofFinite S
  have := h.contractible
  exact contractibleSpace_of_upperSet

end

/-! ## Deleting a weak point in the nine-point case

Contract the strict upper set of the distinguished minimum by lowering
the incomparable maxima. In the complement of that minimum, lower the
middle points outside the cone on the centre.
-/

section

open Set Function

open McCord McCord.Realization

variable {P : Type*} [PartialOrder P] [Finite P] {a z b : P}

namespace Pattern

variable (t : Pattern a z b) (s : Layered P) (hm : (body P).ncard = 3)
include t s hm

theorem upper : ContractibleSpace (OfFinite (Ioi a)) := by
  have hab : a < b := by
    obtain ⟨x, hx, hax⟩ := s.body_above t.min
    exact (hax.lt_of_ne fun e ↦ hx.1 (e ▸ t.min)).trans_le (t.top x hx)
  apply lower_into_cone (show b ∈ Ioi a from hab)
  intro i hi hn _
  have im : IsMax i :=
    by_contra fun h ↦ hn (t.top i ⟨not_isMin_of_lt hi, h⟩)
  obtain ⟨y, hy, hne⟩ := (s.two_stems im).exists_ne z
  refine ⟨y, t.between s hm hy.1 hne, t.top y hy.1,
    (show y ≤ i from hy.2).lt_of_ne (fun e ↦ hy.1.2 (e.symm ▸ im)), ?_⟩
  intro w hw he
  have hw' : w ≠ z := fun e ↦ t.miss ((show a < w from hw).le.trans e.le)
  exact (t.unique_upper hm (body_of_between hw he) hw' hy.1 hne im he.le hy.2
    (fun e ↦ hn e.le)).le

theorem rest (hl : (mins P).ncard = 3) :
    ContractibleSpace (OfFinite ↑(({a} : Set P)ᶜ)) := by
  have hz : z ∈ ({a} : Set P)ᶜ := fun e ↦ t.miss (show z = a from e).ge
  apply lower_into_cone hz
  intro x hx hn hn'
  have he : x ∈ body P := by
    refine ⟨?_, fun e ↦ hn' (t.all _ e)⟩
    intro h
    have hlow : x ∈ lower z := by
      rw [s.omitted_min hl t.mid t.min t.miss]
      exact ⟨h, hx⟩
    exact hn hlow.2
  have hne : x ≠ z := fun e ↦ hn e.le
  obtain ⟨l, hlow, hla⟩ := (s.two_lower he.1).exists_ne a
  have hlz : l ∈ lower z := by
    rw [s.omitted_min hl t.mid t.min t.miss]
    exact ⟨hlow.1, hla⟩
  refine ⟨l, hla, hlz.2, hlow.2.lt_of_ne (fun e ↦ he.1 (e ▸ hlow.1)), ?_⟩
  intro v hv h
  have hv' : IsMin v := by
    by_contra hn
    exact h.ne (s.antichain hm.le ⟨hn, not_isMax_of_lt h⟩ he h.le)
  have ha : a ∈ lower x := ⟨t.min, (t.between s hm he hne).le⟩
  have one : (lower x \ {a}).Subsingleton := by
    rw [← ncard_le_one_iff_subsingleton, ncard_sdiff_singleton_of_mem ha,
      t.two_lower s hm hl he hne]
  exact (one (show v ∈ lower x \ {a} from ⟨⟨hv', h.le⟩, hv⟩) ⟨hlow, hla⟩).le

theorem contract (hl : (mins P).ncard = 3) : ContractibleSpace (OfFinite P) :=
  (CWComplexes.contractibleSpace_iff_of_homotopyEquiv
    (homotopyEquivDeleteOfContractibleUpper a (t.upper s hm))).mpr (t.rest s hm hl)

end Pattern

/-- At nine points, the only possible nontrivial fixed-point cores have contractible
order complex even though the cores themselves are not contractible. -/
theorem Core.weak (s : Core P) (hc : Nat.card P ≤ 9) : ContractibleSpace (OfFinite P) := by
  obtain ⟨hl, hh, hm⟩ := s.equal_sizes hc
  have hs := s.layered (by omega)
  rcases s.pattern hc with ⟨a, u, b, t⟩|⟨a, u, b, t⟩
  · exact t.contract hs hm hl
  exact (finiteRealizationDual P).contractibleSpace_iff.mpr
    (t.contract hs.dual (by rw [dual_body_eq]; exact hm) hh)

end

end TopologyByExample.FinitePoset.SmallFixed
