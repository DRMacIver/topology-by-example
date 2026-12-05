import Engelking.Glossary.Ch3
import Engelking.Ch1.S1_6.I1_6_19
import Engelking.Ch1.S1_6.I1_6_20
import Engelking.Ch2.S2_3.I2_3_37
import Engelking.Ch3.S3_1.I3_1_19
import Engelking.Ch3.S3_1.I3_1_21
import Engelking.Ch3.S3_1.I3_1_22

open Set Topology

namespace Engelking

universe u

/-- The family of singletons is a network for any space. -/
private theorem singletons_isNetwork' {X : Type u} [TopologicalSpace X] :
    IsNetwork (Set.range fun x : X => ({x} : Set X)) := by
  intro x U hU
  exact ⟨{x}, ⟨x, rfl⟩, mem_singleton x, singleton_subset_iff.2 hU.2⟩

/-- A point has character at most the weight: the members of a base that contain `x` form a base
at `x`. -/
private theorem charAt_le_weight_aux {Z : Type u} [TopologicalSpace Z] (x : Z) :
    charAt x ≤ weight Z := by
  obtain ⟨B, hB, hc⟩ := exists_isBase_mk_eq_weight (X := Z)
  rw [← hc]
  exact (charAt_le_mk (hB.isBaseAt x)).trans (Cardinal.mk_le_mk_of_subset fun U hU => hU.1)

/-- There is a countable space whose weight is above `ℵ₀` (a countable subspace of the Cantor
cube with all characters above `ℵ₀`, Example 2.3.37). -/
private theorem exists_countable_aleph0_lt_weight :
    ∃ (Y : Type u) (_ : TopologicalSpace Y), Countable Y ∧ Cardinal.aleph0 < weight Y := by
  obtain ⟨A, hAc, hAd, hchar⟩ := exists_countable_space_charAt_gt_aleph0.{u}
  refine ⟨A, inferInstance, hAc.to_subtype, ?_⟩
  by_contra hle
  rw [not_lt] at hle
  have : Nonempty (CantorCube.{u} Cardinal.continuum.{u}) :=
    ⟨fun _ => show TwoPoint from false⟩
  obtain ⟨a, ha⟩ : A.Nonempty := hAd.nonempty
  exact absurd ((charAt_le_weight_aux (⟨a, ha⟩ : A)).trans hle) (not_le.2 (hchar _))

/-- Engelking 3.1.D.compactness-not-omittable. There is a countable space that has no countable
base, so the weight of that space is uncountable. -/
theorem exists_countable_not_secondCountable :
    ∃ (X : Type u) (_ : TopologicalSpace X), Countable X ∧ ¬ SecondCountable X := by
  obtain ⟨Y, hT, hY, hlt⟩ := exists_countable_aleph0_lt_weight.{u}
  exact ⟨Y, hT, hY, not_le.2 hlt⟩

/-- Engelking 3.1.D.compactness-not-omittable. The equality `nw(X) = w(X)` of Theorem 3.1.19 is not
true for all spaces: compactness cannot be dropped from its hypothesis. -/
theorem not_forall_networkWeight_eq_weight :
    ¬ ∀ (X : Type u) [TopologicalSpace X], networkWeight X = weight X := by
  intro h
  obtain ⟨Y, hT, hY, hlt⟩ := exists_countable_aleph0_lt_weight.{u}
  have hn : networkWeight Y ≤ Cardinal.aleph0 :=
    (networkWeight_le_mk (singletons_isNetwork' (X := Y))).trans
      (Cardinal.mk_range_le.trans Cardinal.mk_le_aleph0)
  have hw : weight Y ≤ Cardinal.aleph0 := by
    rw [← h Y]
    exact hn
  exact absurd hw (not_le.2 hlt)

/-- Engelking 3.1.D.compactness-not-omittable. The bound `w(X) ≤ |X|` of Theorem 3.1.21 is not
true for all spaces: compactness cannot be dropped from its hypothesis. -/
theorem not_forall_weight_le_mk :
    ¬ ∀ (X : Type u) [TopologicalSpace X], weight X ≤ Cardinal.mk X := by
  intro h
  obtain ⟨Y, hT, hY, hlt⟩ := exists_countable_aleph0_lt_weight.{u}
  exact absurd ((h Y).trans Cardinal.mk_le_aleph0) (not_le.2 hlt)

/-- Engelking 3.1.D.compactness-not-omittable. Every countable space without a countable base is
the image of the discrete space `ℕ` under a continuous surjection. -/
theorem exists_continuous_surjection_nat_of_countable_not_secondCountable
    (Y : Type u) [TopologicalSpace Y] (hY : Countable Y) (hnb : ¬ SecondCountable Y) :
    ∃ f : ℕ → Y, @Continuous ℕ Y ⊥ _ f ∧ Function.Surjective f := by
  have hne : Nonempty Y := by
    by_contra hem
    rw [not_nonempty_iff] at hem
    apply hnb
    refine weight_le_iff.2 ⟨∅, ⟨fun U hU => hU.elim, fun V _ hV => ?_⟩, by simp⟩
    obtain ⟨y, _⟩ := hV
    exact hem.false y |>.elim
  obtain ⟨f, hf⟩ := exists_surjective_nat Y
  exact ⟨f, ⟨fun _ _ => trivial⟩, hf⟩

/-- Engelking 3.1.D.compactness-not-omittable. The inequality `w(Y) ≤ w(X)` of Theorem 3.1.22 is
not true for all continuous surjections `X → Y`: compactness of `Y` cannot be dropped. -/
theorem not_forall_weight_le_weight_of_continuous_surjection :
    ¬ ∀ (X Y : Type u) [TopologicalSpace X] [TopologicalSpace Y] (f : X → Y),
      Continuous f → Function.Surjective f → weight Y ≤ weight X := by
  intro h
  obtain ⟨Y, hT, hY, hlt⟩ := exists_countable_aleph0_lt_weight.{u}
  obtain ⟨f, hcf, hsf⟩ :=
    exists_continuous_surjection_nat_of_countable_not_secondCountable Y hY (not_le.2 hlt)
  let _ : TopologicalSpace (ULift.{u} ℕ) := ⊥
  let g : ULift.{u} ℕ → Y := fun z => f z.down
  have hg : Continuous g := ⟨fun _ _ => trivial⟩
  have hgs : Function.Surjective g := fun y => by
    obtain ⟨n, hn⟩ := hsf y
    exact ⟨⟨n⟩, hn⟩
  have hw := h (ULift.{u} ℕ) Y g hg hgs
  have hX : weight (ULift.{u} ℕ) ≤ Cardinal.aleph0 := by
    refine weight_le_iff.2 ⟨Set.range fun z : ULift.{u} ℕ => ({z} : Set (ULift.{u} ℕ)),
      ⟨?_, ?_⟩, Cardinal.mk_range_le.trans Cardinal.mk_le_aleph0⟩
    · rintro _ ⟨z, rfl⟩
      trivial
    · intro V _ hV
      exact ⟨(fun w => ({w} : Set (ULift.{u} ℕ))) '' V, Set.image_subset_range _ _, by
        ext w
        simp⟩
  exact absurd (hw.trans hX) (not_le.2 hlt)

/-- Engelking 3.1.D.compactness-not-omittable (cited from Theorem 3.3.5, not proved here).
Every locally compact space `X` has `nw(X) = w(X)`. This is a weaker hypothesis than
compactness in Theorem 3.1.19. -/
def Cited.networkWeight_eq_weight_of_isLocallyCompactSpace : Prop :=
  ∀ (X : Type u) [TopologicalSpace X], IsLocallyCompactSpace X → networkWeight X = weight X

/-- Engelking 3.1.D.compactness-not-omittable (cited from Theorem 3.3.5, not proved here).
Every locally compact space `X` has `w(X) ≤ |X|`. This follows from `nw(X) = w(X)` for such spaces
together with the elementary bound `nw(X) ≤ |X|`. It is a weaker hypothesis than compactness in
Theorem 3.1.21. -/
def Cited.weight_le_mk_of_isLocallyCompactSpace : Prop :=
  ∀ (X : Type u) [TopologicalSpace X], IsLocallyCompactSpace X → weight X ≤ Cardinal.mk X

/-- Engelking 3.1.D.compactness-not-omittable (cited from Exercise 3.9.E(d), not proved here).
Every space `X` embeddable in a compact perfectly normal space has `w(X) ≤ |X|`. This follows from
`nw(X) = w(X)` for such spaces together with the elementary bound `nw(X) ≤ |X|`. It is a weaker
hypothesis than compactness in Theorem 3.1.21. -/
def Cited.weight_le_mk_of_embeds_in_compact_perfectlyNormal : Prop :=
  ∀ (X : Type u) [TopologicalSpace X],
    (∃ (Y : Type u) (_ : TopologicalSpace Y), IsCompactSpace Y ∧ IsPerfectlyNormal Y ∧
      ∃ e : X → Y, IsEmbedding e) →
    weight X ≤ Cardinal.mk X

/-- Engelking 3.1.D.compactness-not-omittable (cited from Theorem 3.7.19, not proved here).
If a perfect mapping of `X` onto `Y` exists, then `w(Y) ≤ w(X)`. This is a weaker hypothesis than
compactness of `Y` in Theorem 3.1.22. -/
def Cited.weight_le_weight_of_isPerfectMapping : Prop :=
  ∀ (X Y : Type u) [TopologicalSpace X] [TopologicalSpace Y] (f : X → Y),
    IsPerfectMapping f → Function.Surjective f → weight Y ≤ weight X

/-- Engelking 3.1.D.compactness-not-omittable (cited from Exercise 3.9.E(d), not proved here).
If a space embeds in a compact perfectly normal space, then `nw(X) = w(X)`. This is a weaker
hypothesis than compactness in Theorem 3.1.19. -/
def Cited.networkWeight_eq_weight_of_embeds_in_compact_perfectlyNormal : Prop :=
  ∀ (X : Type u) [TopologicalSpace X],
    (∃ (Y : Type u) (_ : TopologicalSpace Y), IsCompactSpace Y ∧ IsPerfectlyNormal Y ∧
      ∃ e : X → Y, IsEmbedding e) →
    networkWeight X = weight X

end Engelking
