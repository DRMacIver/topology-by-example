/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Cardinals.StandardStoneUniform
public import TopologyByExample.Cardinals.StandardCofinality
public import TopologyByExample.Spaces.LiphamLocallyConnectedWitnesses
import TopologyByExample.Crosswalk.AssertDecl

/-!
# Adding limits of uncountable layers

At a new point combine a member of the ultrafilter basis with all but
a small set of the prescribed layer. A countable family of neighbourhoods
still contains a point of that layer.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

universe u

open Set Cardinal Topology

namespace TopologyByExample.Cardinals.Standard

open Filter UniformUltrafilterOmegaOne

namespace Layer

/-- The index set of the uniform ultrafilter. -/
abbrev D := UniformUltrafilterOmegaOne

variable {X : Type} [TopologicalSpace X] {c : D → X} {x : X}

/-- A local description of an added point using a layer of size ℵ₁. -/
def Limit (c : D → X) (x : X) : Prop :=
  ∃ (J : Type) (r : J → X) (B : Set (Set J)), #J = ℵ₁ ∧ #B ≤ ℵ₁ ∧
    (∀ j, r j ≠ x) ∧ (∀ b ∈ B, b.Countable) ∧
    (∀ U : Set X, IsOpen U → x ∈ U → ∃ b ∈ B, r '' bᶜ ⊆ U) ∧
    (∀ b ∈ B, ∀ A ∈ ultra, IsOpen (insert x (c '' A ∪ r '' bᶜ)))

theorem of_finite {J : Type} (hj : #J = ℵ₁) (r : J → X) (hne : ∀ j, r j ≠ x)
    (h : ∀ U : Set X, IsOpen U → x ∈ U → {j | r j ∉ U}.Finite)
    (ho : ∀ b : Set J, b.Finite → ∀ A ∈ ultra, IsOpen (insert x (c '' A ∪ r '' bᶜ))) :
    Limit c x := by
  have : Infinite J := aleph0_le_mk_iff.mp (aleph0_lt_aleph_one.le.trans_eq hj.symm)
  refine ⟨J, r, range (fun s : Finset J ↦ (s : Set J)), hj, mk_range_le.trans_eq
    ((mk_finset_of_infinite _).trans hj), hne, ?_, ?_, ?_⟩
  · rintro _ ⟨s, rfl⟩
    exact s.finite_toSet.countable
  · intro U hu hx
    have hf := h U hu hx
    refine ⟨_, mem_range_self hf.toFinset, image_subset_iff.mpr ?_⟩
    intro j hj
    exact by_contra fun hn ↦ hj (hf.mem_toFinset.mpr hn)
  · rintro _ ⟨s, rfl⟩
    exact ho _ s.finite_toSet

theorem Limit.pseudocharacter [T1Space X] (h : Limit c x) :
    ℵ₁ ≤ Cardinals.pseudocharacter X := by
  obtain ⟨J, r, B, hj, _, hne, hcnt, hs, -⟩ := h
  rw [aleph_one_le_iff]
  by_contra! hp
  obtain ⟨V, hv, he, hc⟩ := (pseudocharacter_le_iff le_rfl).mp hp x
  have hx : x ∈ ⋂₀ V := he.symm ▸ mem_singleton x
  choose b hb hsub using fun v : V ↦ hs _ (hv _ v.property) (mem_sInter.mp hx _ v.property)
  have : Countable V := mk_le_aleph0_iff.mp hc
  have hcov : Set.univ ⊆ ⋃ v, b v := by
    intro j _
    by_contra hn
    apply hne j
    apply mem_singleton_iff.mp
    rw [← he]
    exact mem_sInter.mpr fun v hV ↦ hsub ⟨v, hV⟩
      ⟨j, fun hm ↦ hn (mem_iUnion.mpr ⟨⟨v, hV⟩, hm⟩), rfl⟩
  have hc := (countable_iUnion fun v ↦ hcnt _ (hb v)).mono hcov
  exact aleph0_lt_aleph_one.not_ge (hj.ge.trans (mk_le_aleph0_iff.mpr (countable_univ_iff.mp hc)))

theorem uniform_large : ℵ₁ ≤ uniformCharacter :=
  le_trans (b := aleph 2) (by rw [← one_add_one_eq_two, ← succ_aleph]; exact Order.le_succ _)
    aleph_two_le_uniformCharacter

private theorem hu : ℵ₀ ≤ uniformCharacter := aleph0_lt_aleph_one.le.trans uniform_large

/-- Numerical estimates common to the four extensions. -/
structure Profile (X : Type) [TopologicalSpace X] : Prop where
  size : #X = ℵ₁
  character : Cardinals.character X ≤ uniformCharacter
  piCharacter : uniformCharacter ≤ Cardinals.piCharacter X
  pseudocharacter : ℵ₁ ≤ Cardinals.pseudocharacter X
  tightness : ℵ₁ ≤ Cardinals.tightness X
  spread : ℵ₁ ≤ Cardinals.spread X

theorem profile [T1Space X] (hi : Function.Injective c)
    (ho : ∀ A ∈ ultra, IsOpen (c '' A))
    (hm : ∀ U : Set X, IsOpen U → U.Nonempty → c ⁻¹' U ∈ ultra)
    (hc : (range c)ᶜ.Countable) (hn : (range c)ᶜ.Nonempty)
    (hl : ∀ x, x ∉ range c → Limit c x) : Profile X := by
  have he : IsOpenEmbedding c := by
    refine .of_continuous_injective_isOpenMap (continuous_def.mpr ?_) hi ?_
    · intro U hU
      rcases U.eq_empty_or_nonempty with rfl | h
      · simp
      exact isOpen_iff.mpr (Or.inl (hm _ hU h))
    intro A hA
    rcases isOpen_iff.mp hA with h | rfl
    · exact ho _ h
    simp
  obtain ⟨x, hx⟩ := hn
  refine ⟨?_, ?_, ?_, (hl x hx).pseudocharacter,
    uniform_tightness.trans (tightness_le_of_isEmbedding he.isEmbedding),
    uniform_extent.trans ((extent_le_spread _).trans (spread_le_of_isEmbedding he.isEmbedding))⟩
  · refine le_antisymm ?_ (uniform_size.ge.trans (mk_le_of_injective hi))
    rw [← mk_univ, ← union_compl_self (range c)]
    exact (mk_union_le _ _).trans ((add_le_add (mk_range_le.trans_eq uniform_size)
      ((le_aleph0_iff_set_countable.mpr hc).trans aleph0_lt_aleph_one.le)).trans_eq
        (add_eq_self aleph0_lt_aleph_one.le))
  · rw [character_le_iff hu]
    intro y
    by_cases hy : y ∈ range c
    · obtain ⟨i, rfl⟩ := hy
      refine local_base_of_trace (p := ultra) (ι := c) le_rfl
        (fun _ ho hx ↦ hm _ ho ⟨_, hx⟩) ?_
      intro A hA
      rw [← image_insert_eq]
      exact ho _ (mem_of_superset hA (subset_insert _ _))
    obtain ⟨J, r, B, _, hb, _, _, hs, hop⟩ := hl y hy
    obtain ⟨C, hC, hr, hc⟩ := (ultraCharacter_le_iff ultra).mp (le_refl uniformCharacter)
    let V := fun p : C × B ↦ insert y (c '' p.1.val ∪ r '' p.2.valᶜ)
    refine ⟨range V, ?_, ?_, mk_range_le.trans ?_⟩
    · rintro _ ⟨p, rfl⟩
      exact ⟨hop _ p.2.property _ (hC _ p.1.property), mem_insert _ _⟩
    · intro U ho hx
      obtain ⟨b, hB, hb⟩ := hs U ho hx
      obtain ⟨A, ha, hsub⟩ := hr _ (hm _ ho ⟨_, hx⟩)
      exact ⟨_, mem_range_self ((⟨A, ha⟩ : C), (⟨b, hB⟩ : B)),
        insert_subset hx (union_subset (image_subset_iff.mpr hsub) hb)⟩
    rw [mk_prod, lift_id, lift_id]
    exact (mul_le_mul' hc (hb.trans uniform_large)).trans_eq (mul_eq_self hu)
  have hp : (ultra : Filter D) ≤ cofinite :=
    fun _ h ↦ mem_ultra_of_countable_compl (mem_cofinite.mp h).countable
  exact ultraCharacter_le_piCharacter_of_trace hp hi ho (fun U h hn _ ↦ hm U h hn)

assert_standard_axioms profile

end Layer

end TopologyByExample.Cardinals.Standard
