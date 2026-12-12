/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.CdhOrbits
public import TopologyByExample.Theorems.TriageBatch5Theorems

/-!
# Cardinalities of finite pointwise stabilizers in CDH spaces

Encode sequences by their graphs outside a countable dense set. Countable dense homogeneity
transports all resulting sets to a fixed target. Normalizing the transports on a finite set
costs only a countable factor. In a Hausdorff space restriction to a dense set gives the
matching upper bound.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section

open Cardinal Set TopologicalSpace

namespace TopologyByExample.HomeoGroups

variable {X : Type*} [TopologicalSpace X]

/-- The homeomorphisms fixing every point of a set. -/
def pointwiseStabilizer (F : Set X) : Set (X ≃ₜ X) := {h | ∀ x ∈ F, h x = x}

/-- Encode a family of distinct homeomorphisms by their restrictions to a set and
the residual homeomorphisms fixing that set pointwise. -/
private theorem nonempty_embedding_restriction_stabilizer {I : Type*} {F D : Set X}
    (g : I → (X ≃ₜ X)) (hg : Function.Injective g) (hm : ∀ i, MapsTo (g i) F D) :
    Nonempty (I ↪ ((F → D) × pointwiseStabilizer F)) := by
  classical
  let r : I → F → D := fun i x ↦ ⟨g i x, hm i x.property⟩
  choose rep hrep using fun t : range r ↦ t.property
  let k (i : I) := rep ⟨r i, mem_range_self i⟩
  have hk (i : I) : r (k i) = r i := hrep _
  have hfix (i : I) : (g i).trans (g (k i)).symm ∈ pointwiseStabilizer F := by
    intro x hx
    have he : g (k i) x = g i x := congrArg Subtype.val (congrFun (hk i) ⟨x, hx⟩)
    exact ((g (k i)).symm_apply_eq).mpr he.symm
  refine ⟨⟨fun i ↦ (r i, ⟨_, hfix i⟩), ?_⟩⟩
  intro i j he
  have hr : r i = r j := congrArg Prod.fst he
  have heq : k i = k j := congrArg rep (Subtype.ext hr)
  have ht : (g i).trans (g (k i)).symm = (g j).trans (g (k j)).symm :=
    congrArg (fun z ↦ z.2.val) he
  rw [heq] at ht
  apply hg
  ext x
  exact (g (k j)).symm.injective (congrArg (fun h : X ≃ₜ X ↦ h x) ht)

section Separable

variable [SeparableSpace X] [CountableDenseHomogeneousSpace X]

/-- With no separation assumption, the pointwise stabilizer of a finite set in a non-discrete
separable CDH space has at least as many elements as there are sequences in the space. -/
theorem power_aleph0_le_pointwiseStabilizer (hnd : ¬DiscreteTopology X)
    {F : Set X} (hF : F.Finite) : #X ^ ℵ₀ ≤ #(pointwiseStabilizer F) := by
  classical
  have : Uncountable X := by
    rw [uncountable_iff_not_countable]
    exact fun _ ↦ countable_not_discrete_not_cdh hnd inferInstance
  obtain ⟨S, hc, hd⟩ := exists_countable_dense X
  let D := S ∪ F
  have hD : D.Countable := hc.union hF.countable
  have hdD : Dense D := hd.mono subset_union_left
  have hsize : #(ℕ × X) = #(Dᶜ : Set X) := by
    rw [mk_compl_of_infinite D ((le_aleph0_iff_set_countable.mpr hD).trans_lt aleph0_lt_mk)]
    simp [mk_prod]
  obtain ⟨e⟩ := Cardinal.eq.mp hsize
  let code (s : ℕ → X) (n : ℕ) := (e (n, s n)).val
  let A (s : ℕ → X) := D ∪ range (code s)
  have hA : Function.Injective A := by
    intro s t h
    funext n
    have hm : code s n ∈ A t := h ▸ (show code s n ∈ A s from Or.inr (mem_range_self n))
    obtain ⟨m, he⟩ := hm.resolve_left (e (n, s n)).property
    have hp : (m, t m) = (n, s n) := e.injective (Subtype.ext he)
    obtain ⟨rfl, heq⟩ := Prod.mk.inj hp
    exact heq.symm
  choose g hg using fun s ↦ CountableDenseHomogeneousSpace.out (A s) D
    (hD.union (countable_range _)) (hdD.mono subset_union_left) hD hdD
  have hinj : Function.Injective g := by
    intro s t he
    apply hA
    apply Set.image_injective.mpr (g t).injective
    rw [hg t, ← he, hg s]
  have hm (s) : MapsTo (g s) F D := fun x hx ↦
    hg s ▸ mem_image_of_mem (g s) (show x ∈ A s from Or.inl (Or.inr hx))
  obtain ⟨emb⟩ := nonempty_embedding_restriction_stabilizer g hinj hm
  have hbound : #X ^ ℵ₀ ≤ #(F → D) * #(pointwiseStabilizer F) := by
    simpa [mk_prod, mk_arrow] using mk_le_of_injective emb.injective
  have : Finite F := hF.to_subtype
  have : Countable D := hD.to_subtype
  have hlt : ℵ₀ < #X ^ ℵ₀ := aleph0_lt_continuum.trans_le
    (power_le_power_right (two_le_iff.mpr (exists_pair_ne X)))
  exact le_of_not_gt fun h ↦ (mul_lt_of_lt hlt.le (mk_le_aleph0.trans_lt hlt) h).not_ge hbound

/-- In particular, the pointwise stabilizer of any finite set has size at least continuum. -/
theorem continuum_le_pointwiseStabilizer (hnd : ¬DiscreteTopology X)
    {F : Set X} (hF : F.Finite) : 𝔠 ≤ #(pointwiseStabilizer F) := by
  have : Nontrivial X := not_subsingleton_iff_nontrivial.mp fun _ ↦ hnd inferInstance
  exact (power_le_power_right (two_le_iff.mpr (exists_pair_ne X))).trans
    (power_aleph0_le_pointwiseStabilizer hnd hF)

/-- For Hausdorff spaces the bound is exact, including for the empty fixed set. -/
theorem mk_pointwiseStabilizer [T2Space X] (hnd : ¬DiscreteTopology X)
    {F : Set X} (hF : F.Finite) : #(pointwiseStabilizer F) = #X ^ ℵ₀ := by
  refine le_antisymm ?_ (power_aleph0_le_pointwiseStabilizer hnd hF)
  obtain ⟨D, hc, hd⟩ := exists_countable_dense X
  let r : pointwiseStabilizer F → D → X := fun g x ↦ g.val x
  have hr : Function.Injective r := by
    intro g h he
    apply Subtype.ext
    exact Homeomorph.ext fun x ↦ congrFun (Continuous.ext_on hd g.val.continuous h.val.continuous
      (fun y hy ↦ congrFun he ⟨y, hy⟩)) x
  have : Nonempty X := not_isEmpty_iff.mp fun _ ↦ hnd inferInstance
  apply (mk_le_of_injective hr).trans
  rw [mk_arrow, lift_id, lift_id]
  exact power_le_power_left (mk_ne_zero _) (le_aleph0_iff_set_countable.mpr hc)

end Separable

/-- A second-countable T₀ space has at most continuum many homeomorphisms. Each is determined
by the pairs of basic opens for which it maps the first into the second. -/
theorem mk_homeomorph_le_continuum [SecondCountableTopology X] [T0Space X] :
    #(X ≃ₜ X) ≤ 𝔠 := by
  obtain ⟨b, hc, _, hb⟩ := exists_countable_basis X
  have : Countable b := hc.to_subtype
  let code : (X ≃ₜ X) → Set (b × b) := fun g ↦ {p | MapsTo g p.1.val p.2.val}
  have hinj : Function.Injective code := by
    intro g h he
    ext x
    apply hb.eq_iff.mpr
    intro V hV
    have aux (f : X ≃ₜ X) : f x ∈ V ↔ ∃ U : b, x ∈ U.val ∧ (U, ⟨V, hV⟩) ∈ code f := by
      refine ⟨fun hx ↦ ?_, fun ⟨_, hx, hm⟩ ↦ hm hx⟩
      obtain ⟨U, hU, hxU, hUV⟩ := hb.exists_subset_of_mem_open
        (show x ∈ f ⁻¹' V from hx) ((hb.isOpen hV).preimage f.continuous)
      exact ⟨⟨U, hU⟩, hxU, hUV⟩
    rw [aux g, aux h, he]
  apply (mk_le_of_injective hinj).trans
  rw [mk_set, ← two_power_aleph0]
  exact power_le_power_left two_ne_zero mk_le_aleph0

/-- Second countability gives an exact continuum bound without a separation assumption. -/
theorem mk_pointwiseStabilizer_of_secondCountable [SecondCountableTopology X]
    [CountableDenseHomogeneousSpace X] (hnd : ¬DiscreteTopology X) {F : Set X} (hF : F.Finite) :
    #(pointwiseStabilizer F) = 𝔠 := by
  have : T0Space X := separable_cdh_t0Space
  refine le_antisymm (le_trans ?_ (mk_homeomorph_le_continuum (X := X)))
    (continuum_le_pointwiseStabilizer hnd hF)
  exact mk_le_of_injective (Subtype.val_injective (p := (· ∈ pointwiseStabilizer F)))

end TopologyByExample.HomeoGroups
