/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.OpenProblems.Resolved.LindelofCones.ConeFamily
public import TopologyByExample.Forcing.LindelofCones.Sentences
public import TopologyByExample.OpenProblems.Resolved.LindelofCones.Uniformisation
public import TopologyByExample.Axioms.Independence.Club
import TopologyByExample.Forcing.PartitionForcing.Width
import TopologyByExample.Crosswalk.AssertDecl

/-!
# Lindelöf cones in the universe of sets

In the class of all sets, the principle of Lindelöf cones for models of set theory agrees with the
principle for topological spaces.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set Cardinal

namespace TopologyByExample.Forcing

open TransitiveModel PartitionForcing ConeSpaces

/-- The set of von Neumann ordinals which corresponds to a set of countable ordinals. -/
private noncomputable abbrev cd (z : Set LadderIndex) : ZFSet.{0} := setEquivSubset omegaOneOrd z

private noncomputable abbrev pt (a : LadderIndex) : ZFSet.{0} := toZFSetOrderIso omegaOneOrd a

private theorem pt_mem_cd {a : LadderIndex} {z : Set LadderIndex} : pt a ∈ cd z ↔ a ∈ z :=
  toZFSetOrderIso_mem_setEquivSubset_iff

private theorem cd_subset (z : Set LadderIndex) : cd z ⊆ omegaOneOrd.toZFSet :=
  (setEquivSubset omegaOneOrd z).property

private theorem cd_inj {y z : Set LadderIndex} (h : cd y = cd z) : y = z :=
  coe_setEquivSubset_inj.1 h

private theorem exists_cd {x : ZFSet.{0}} (h : x ⊆ omegaOneOrd.toZFSet) : ∃ z, cd z = x :=
  ⟨_, coe_setEquivSubset_symm ⟨x, h⟩⟩

private theorem exists_pt {x : ZFSet.{0}} (h : x ∈ omegaOneOrd.toZFSet) : ∃ a, pt a = x :=
  exists_toZFSetOrderIso_eq h

private theorem cd_subset_cd {y z : Set LadderIndex} : cd y ⊆ cd z ↔ y ⊆ z := by
  refine ⟨fun h a ha ↦ pt_mem_cd.1 (h (pt_mem_cd.2 ha)), fun h x hx ↦ ?_⟩
  obtain ⟨a, ha, rfl⟩ := mem_setEquivSubset.1 hx
  exact pt_mem_cd.2 (h ha)

private theorem forall_cd {z : Set LadderIndex} {P : ZFSet.{0} → Prop} :
    (∀ b ∈ cd z, P b) ↔ ∀ a ∈ z, P (pt a) := by
  refine ⟨fun h a ha ↦ h _ (pt_mem_cd.2 ha), fun h x hx ↦ ?_⟩
  obtain ⟨a, ha, rfl⟩ := mem_setEquivSubset.1 hx
  exact h a ha

private theorem disjoint_cd {y z : Set LadderIndex} : (∀ b ∈ cd z, b ∉ cd y) ↔ Disjoint z y := by
  rw [forall_cd, disjoint_left]
  exact forall₂_congr fun a _ ↦ not_congr pt_mem_cd

private theorem countable_cd {z : Set LadderIndex} :
    IsCountableIn (Set.univ : Set ZFSet.{0}) (cd z) ↔ z.Countable :=
  isCountableIn_univ_iff.trans card_setEquivSubset_le_aleph0_iff

/-- A set of sets is countable in the universe if and only if it is countable. -/
private theorem countable_iff {A : ZFSet.{0}} :
    IsCountableIn (Set.univ : Set ZFSet.{0}) A ↔ {x | x ∈ A}.Countable := by
  rw [isCountableIn_univ_iff, ← Cardinal.le_aleph0_iff_set_countable]
  have h : #{x | x ∈ A} = Cardinal.lift.{1, 0} (ZFSet.card A) := ZFSet.cardinalMk_coe_sort
  rw [h, Cardinal.lift_le_aleph0]

private theorem finitePart_cd {z : Set LadderIndex} :
    FinitePartIn (Set.univ : Set ZFSet.{0}) omegaOneOrd.toZFSet (cd z) ↔ z.Finite := by
  have he : {x | x ∈ cd z} = pt '' z := by
    ext x
    exact mem_setEquivSubset
  have hinj : Function.Injective pt := fun _ _ h ↦ toZFSetOrderIso_injective h
  rw [FinitePartIn, and_iff_right (cd_subset z), ← Set.finite_image_iff hinj.injOn, ← he]
  constructor
  · rintro ⟨n, hn, h⟩
    obtain ⟨n, rfl⟩ := mem_omega_iff.mp hn
    exact Set.finite_of_encard_le_coe ((size_le_of_injection h).trans_eq (size_zfNat n))
  · intro h
    refine ⟨_, zfNat_mem_omega h.toFinset.card, ?_⟩
    rw [hasInjectionIn_iff_size (mem_univ _) (mem_univ _) (size_zfNat _ ▸ ENat.natCast_ne_top _),
      size_zfNat, size, h.encard_eq_coe_toFinset_card]

/-- The set of pairs which corresponds to a set of pairs of sets of countable ordinals. -/
private noncomputable def cdPairs (U : Set (Set LadderIndex × Set LadderIndex)) : ZFSet.{0} :=
  ZFSet.sep (fun x ↦ ∃ p ∈ U, x = ZFSet.pair (cd p.1) (cd p.2))
    (ZFSet.prod omegaOneOrd.toZFSet.powerset omegaOneOrd.toZFSet.powerset)

private theorem mem_cdPairs {U : Set (Set LadderIndex × Set LadderIndex)} {x : ZFSet.{0}} :
    x ∈ cdPairs U ↔ ∃ p ∈ U, x = ZFSet.pair (cd p.1) (cd p.2) := by
  rw [cdPairs, ZFSet.mem_sep, and_iff_right_iff_imp]
  rintro ⟨p, -, rfl⟩
  exact ZFSet.pair_mem_prod.mpr ⟨ZFSet.mem_powerset.mpr (cd_subset _),
    ZFSet.mem_powerset.mpr (cd_subset _)⟩

private theorem pair_inj {p q : Set LadderIndex × Set LadderIndex}
    (h : ZFSet.pair (cd p.1) (cd p.2) = ZFSet.pair (cd q.1) (cd q.2)) : p = q :=
  Prod.ext (cd_inj (ZFSet.pair_inj.mp h).1) (cd_inj (ZFSet.pair_inj.mp h).2)

private theorem lindelof_iff {Y : ZFSet.{0}} (hY : ∀ y ∈ Y, y ⊆ omegaOneOrd.toZFSet) :
    (∀ U ∈ (Set.univ : Set ZFSet.{0}), (∀ x ∈ U, ∃ s ∈ (Set.univ : Set ZFSet.{0}),
      ∃ t ∈ (Set.univ : Set ZFSet.{0}), x = ZFSet.pair s t ∧
        FinitePartIn (Set.univ : Set ZFSet.{0}) omegaOneOrd.toZFSet s ∧
        FinitePartIn (Set.univ : Set ZFSet.{0}) omegaOneOrd.toZFSet t) →
      ∃ V ∈ (Set.univ : Set ZFSet.{0}), V ⊆ U ∧ IsCountableIn (Set.univ : Set ZFSet.{0}) V ∧
        ∀ y ∈ Y, ∀ s ∈ (Set.univ : Set ZFSet.{0}), ∀ t ∈ (Set.univ : Set ZFSet.{0}),
          ZFSet.pair s t ∈ U → s ⊆ y → (∀ b ∈ t, b ∉ y) →
            ∃ s' ∈ (Set.univ : Set ZFSet.{0}), ∃ t' ∈ (Set.univ : Set ZFSet.{0}),
              ZFSet.pair s' t' ∈ V ∧ s' ⊆ y ∧ ∀ b ∈ t', b ∉ y) ↔
    ∀ U : Set (Set LadderIndex × Set LadderIndex), (∀ p ∈ U, p.1.Finite ∧ p.2.Finite) →
      ∃ V ⊆ U, V.Countable ∧ ∀ y ∈ {z | cd z ∈ Y}, ∀ p ∈ U, p.1 ⊆ y → Disjoint p.2 y →
        ∃ q ∈ V, q.1 ⊆ y ∧ Disjoint q.2 y := by
  constructor
  · intro h U hU
    obtain ⟨V, -, hVU, hVc, hV⟩ := h (cdPairs U) (mem_univ _) fun x hx ↦ by
      obtain ⟨p, hp, rfl⟩ := mem_cdPairs.1 hx
      exact ⟨_, mem_univ _, _, mem_univ _, rfl, finitePart_cd.2 (hU p hp).1,
        finitePart_cd.2 (hU p hp).2⟩
    refine ⟨{p | ZFSet.pair (cd p.1) (cd p.2) ∈ V}, fun p hp ↦ ?_, ?_, fun y hy p hp h1 h2 ↦ ?_⟩
    · obtain ⟨q, hq, he⟩ := mem_cdPairs.1 (hVU (show ZFSet.pair (cd p.1) (cd p.2) ∈ V from hp))
      exact pair_inj he ▸ hq
    · exact (countable_iff.1 hVc).preimage
        (f := fun p : Set LadderIndex × Set LadderIndex ↦ ZFSet.pair (cd p.1) (cd p.2))
        fun _ _ he ↦ pair_inj he
    · obtain ⟨s, -, t, -, hst, hs, ht⟩ := hV _ hy _ (mem_univ _) _ (mem_univ _)
        (mem_cdPairs.2 ⟨p, hp, rfl⟩) (cd_subset_cd.2 h1) (disjoint_cd.2 h2)
      obtain ⟨q, -, he⟩ := mem_cdPairs.1 (hVU hst)
      obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp he
      exact ⟨q, hst, cd_subset_cd.1 hs, disjoint_cd.1 ht⟩
  · intro h U _ hU
    have hUp {s t : ZFSet.{0}} (hst : ZFSet.pair s t ∈ U) : ∃ p : Set LadderIndex × Set LadderIndex,
        cd p.1 = s ∧ cd p.2 = t ∧ p.1.Finite ∧ p.2.Finite := by
      obtain ⟨s', -, t', -, he, hs, ht⟩ := hU _ hst
      obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp he
      obtain ⟨p, rfl⟩ := exists_cd hs.1
      obtain ⟨q, rfl⟩ := exists_cd ht.1
      exact ⟨(p, q), rfl, rfl, finitePart_cd.1 hs, finitePart_cd.1 ht⟩
    obtain ⟨V, hVU, hVc, hV⟩ := h {p | ZFSet.pair (cd p.1) (cd p.2) ∈ U} fun p hp ↦ by
      obtain ⟨q, h1, h2, hq⟩ := hUp (show ZFSet.pair (cd p.1) (cd p.2) ∈ U from hp)
      rwa [cd_inj h1, cd_inj h2] at hq
    refine ⟨cdPairs V, mem_univ _, fun x hx ↦ ?_, ?_, fun y hy s _ t _ hst h1 h2 ↦ ?_⟩
    · obtain ⟨p, hp, rfl⟩ := mem_cdPairs.1 hx
      exact hVU hp
    · refine countable_iff.2 ((hVc.image fun p ↦ ZFSet.pair (cd p.1) (cd p.2)).mono fun x hx ↦ ?_)
      obtain ⟨p, hp, rfl⟩ := mem_cdPairs.1 hx
      exact ⟨p, hp, rfl⟩
    · obtain ⟨p, rfl, rfl, -⟩ := hUp hst
      obtain ⟨y, rfl⟩ := exists_cd (hY y hy)
      obtain ⟨q, hq, hs, ht⟩ := hV y hy p hst (cd_subset_cd.1 h1) (disjoint_cd.1 h2)
      exact ⟨_, mem_univ _, _, mem_univ _, mem_cdPairs.2 ⟨q, hq, rfl⟩, cd_subset_cd.2 hs,
        disjoint_cd.2 ht⟩

private theorem agree_iff {Y : ZFSet.{0}} (hY : ∀ y ∈ Y, y ⊆ omegaOneOrd.toZFSet)
    {s z : Set LadderIndex} : (∃ y ∈ Y, ∀ b ∈ cd s, b ∈ y ↔ b ∈ cd z) ↔
      ∃ y ∈ {z | cd z ∈ Y}, ∀ a ∈ s, a ∈ y ↔ a ∈ z := by
  constructor
  · rintro ⟨y, hy, h⟩
    obtain ⟨y, rfl⟩ := exists_cd (hY y hy)
    exact ⟨y, hy, fun a ha ↦ pt_mem_cd.symm.trans ((h _ (pt_mem_cd.2 ha)).trans pt_mem_cd)⟩
  · rintro ⟨y, hy, h⟩
    exact ⟨_, hy, forall_cd.2 fun a ha ↦ pt_mem_cd.trans ((h a ha).trans pt_mem_cd.symm)⟩

/-- The conditions on a set `Y` of sets of countable ordinals in the two forms of the principle. -/
private theorem family_iff {Y : ZFSet.{0}} (hY : ∀ y ∈ Y, y ⊆ omegaOneOrd.toZFSet) :
    ((∀ y ∈ Y, y ⊆ omegaOneOrd.toZFSet ∧ IsCountableIn (Set.univ : Set ZFSet.{0}) y) ∧
      (∀ z ∈ (Set.univ : Set ZFSet.{0}), z ⊆ omegaOneOrd.toZFSet →
        (∀ s ∈ (Set.univ : Set ZFSet.{0}),
          FinitePartIn (Set.univ : Set ZFSet.{0}) omegaOneOrd.toZFSet s →
            ∃ y ∈ Y, ∀ b ∈ s, b ∈ y ↔ b ∈ z) → z ∈ Y) ∧
      (∀ b ∈ omegaOneOrd.toZFSet, ∃ y ∈ Y, b ∈ y) ∧
      (∀ b ∈ omegaOneOrd.toZFSet, ∀ c ∈ omegaOneOrd.toZFSet, b ≠ c → ∃ y ∈ Y, ¬(b ∈ y ↔ c ∈ y))) ↔
    ((∀ y ∈ {z | cd z ∈ Y}, y.Countable) ∧
      (∀ z : Set LadderIndex, (∀ s : Set LadderIndex, s.Finite →
        ∃ y ∈ {z | cd z ∈ Y}, ∀ a ∈ s, a ∈ y ↔ a ∈ z) → z ∈ {z | cd z ∈ Y}) ∧
      (∀ a, ∃ y ∈ {z | cd z ∈ Y}, a ∈ y) ∧
      (∀ a b, a ≠ b → ∃ y ∈ {z | cd z ∈ Y}, ¬(a ∈ y ↔ b ∈ y))) := by
  refine and_congr ⟨fun h y hy ↦ countable_cd.1 (h _ hy).2, fun h y hy ↦ ⟨hY y hy, ?_⟩⟩
    (and_congr ⟨fun h z hz ↦ ?_, fun h z _ hz hs ↦ ?_⟩ (and_congr ⟨fun h a ↦ ?_, fun h b hb ↦ ?_⟩
      ⟨fun h a b hab ↦ ?_, fun h b hb c hc hbc ↦ ?_⟩))
  · obtain ⟨y, rfl⟩ := exists_cd (hY y hy)
    exact countable_cd.2 (h y hy)
  · refine h _ (mem_univ _) (cd_subset z) fun s _ hs ↦ ?_
    obtain ⟨s, rfl⟩ := exists_cd hs.1
    exact (agree_iff hY).2 (hz s (finitePart_cd.1 hs))
  · obtain ⟨z, rfl⟩ := exists_cd hz
    exact h z fun s h ↦ (agree_iff hY).1 (hs _ (mem_univ _) (finitePart_cd.2 h))
  · obtain ⟨y, hy, ha⟩ := h (pt a) (toZFSetOrderIso omegaOneOrd a).property
    obtain ⟨y, rfl⟩ := exists_cd (hY y hy)
    exact ⟨y, hy, pt_mem_cd.1 ha⟩
  · obtain ⟨a, rfl⟩ := exists_pt hb
    obtain ⟨y, hy, ha⟩ := h a
    exact ⟨_, hy, pt_mem_cd.2 ha⟩
  · obtain ⟨y, hy, hn⟩ := h (pt a) (toZFSetOrderIso omegaOneOrd a).property (pt b)
      (toZFSetOrderIso omegaOneOrd b).property fun he ↦ hab (toZFSetOrderIso_injective he)
    obtain ⟨y, rfl⟩ := exists_cd (hY y hy)
    exact ⟨y, hy, fun he ↦ hn (pt_mem_cd.trans (he.trans pt_mem_cd.symm))⟩
  · obtain ⟨a, rfl⟩ := exists_pt hb
    obtain ⟨b, rfl⟩ := exists_pt hc
    obtain ⟨y, hy, hn⟩ := h a b fun he ↦ hbc (he ▸ rfl)
    exact ⟨_, hy, fun he ↦ hn (pt_mem_cd.symm.trans (he.trans pt_mem_cd))⟩

/-- The principle of Lindelöf cones computed in the universe of sets is the principle for
topological spaces. -/
theorem lindelofConesIn_univ_iff :
    LindelofConesIn (Set.univ : Set ZFSet.{0}) ↔ LindelofCones := by
  rw [lindelofCones_iff_coneFamily mk_ladderIndex, LindelofConesIn, aleph1In_univ_eq_omegaOneOrd]
  constructor
  · rintro ⟨Y, -, h1, h2, h3, h4, h5⟩
    have hY := fun y hy ↦ (h1 y hy).1
    obtain ⟨g1, g2, g3, g4⟩ := (family_iff hY).1 ⟨h1, h2, h3, h4⟩
    exact ⟨_, g1, g2, g3, g4, (lindelof_iff hY).1 h5⟩
  · rintro ⟨Y₀, g1, g2, g3, g4, g5⟩
    let Y : ZFSet.{0} := ZFSet.sep (fun y ↦ ∃ z ∈ Y₀, cd z = y) omegaOneOrd.toZFSet.powerset
    have hY : ∀ y ∈ Y, y ⊆ omegaOneOrd.toZFSet := fun y hy ↦
      ZFSet.mem_powerset.mp (ZFSet.mem_sep.mp hy).1
    have he : {z | cd z ∈ Y} = Y₀ := by
      ext z
      constructor
      · intro hz
        obtain ⟨z', hz', h⟩ := (ZFSet.mem_sep.mp (show cd z ∈ Y from hz)).2
        exact cd_inj h ▸ hz'
      · intro hz
        change cd z ∈ Y
        exact ZFSet.mem_sep.mpr ⟨ZFSet.mem_powerset.mpr (cd_subset z), z, hz, rfl⟩
    obtain ⟨h1, h2, h3, h4⟩ := (family_iff hY).2 (he.symm ▸ ⟨g1, g2, g3, g4⟩)
    exact ⟨Y, mem_univ _, h1, h2, h3, h4, (lindelof_iff hY).2 (he.symm ▸ g5)⟩

assert_standard_axioms lindelofConesIn_univ_iff

end TopologyByExample.Forcing
