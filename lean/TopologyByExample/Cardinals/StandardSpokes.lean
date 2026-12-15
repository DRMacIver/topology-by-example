/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Cardinals.StandardLimits
public import TopologyByExample.Cardinals.StandardDominatingReal
import TopologyByExample.Crosswalk.AssertDecl

/-!
# Fans with continuum many spokes

Each punctured spoke is discrete. The neighbourhoods of the common vertex are
obtained by deleting finitely many points per spoke. The size of a punctured
spoke determines pseudocharacter, while the cofinality of the pointwise order
on the real-indexed families of natural numbers determines character.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

open Set Cardinal Topology

namespace TopologyByExample.Cardinals.Standard

/-- A fan with continuum many spokes, given by its vertex and spoke parametrisation. -/
structure Spokes (X A : Type) [TopologicalSpace X] where
  /-- The common vertex. -/
  vertex : X
  /-- The points on the punctured spokes. -/
  pt : ℝ → A → X
  /-- No spoke point is the vertex. -/
  ne : ∀ r a, pt r a ≠ vertex
  /-- The points are uniquely indexed. -/
  inj : ∀ {r a s b}, pt r a = pt s b → r = s ∧ a = b
  /-- Every point is accounted for. -/
  cases : ∀ x, x = vertex ∨ ∃ r a, x = pt r a
  /-- Neighbourhoods of the vertex omit finitely many points in each spoke. -/
  isOpen_iff : ∀ {U : Set X}, IsOpen U ↔
    (vertex ∈ U → ∀ r, {a | pt r a ∉ U}.Finite)

namespace Spokes

variable {X A : Type} [TopologicalSpace X] (s : Spokes X A)

/-- The open set obtained by omitting the specified points from each spoke. -/
def basic (g : ℝ → Finset A) : Set X :=
  {x | ∀ r a, x = s.pt r a → a ∉ g r}

theorem vertex_mem (g : ℝ → Finset A) : s.vertex ∈ s.basic g :=
  fun r a he ↦ (s.ne r a he.symm).elim

theorem pt_mem {g : ℝ → Finset A} {r : ℝ} {a : A} :
    s.pt r a ∈ s.basic g ↔ a ∉ g r := by
  refine ⟨fun h ↦ h r a rfl, fun h t b he ↦ ?_⟩
  obtain ⟨rfl, rfl⟩ := s.inj he
  exact h

theorem basic_open (g : ℝ → Finset A) : IsOpen (s.basic g) := by
  apply s.isOpen_iff.mpr
  intro _ r
  simp only [s.pt_mem, not_not]
  exact (g r).finite_toSet

theorem isolated (r : ℝ) (a : A) : IsOpen ({s.pt r a} : Set X) :=
  s.isOpen_iff.mpr (fun h ↦ (s.ne r a (mem_singleton_iff.mp h).symm).elim)

theorem closed_pt (r : ℝ) (a : A) : IsClosed ({s.pt r a} : Set X) := by
  rw [← isOpen_compl_iff, s.isOpen_iff]
  intro _ t
  refine (finite_singleton a).subset fun b hb ↦ ?_
  have he : s.pt t b = s.pt r a := of_not_not hb
  exact (s.inj he).2

include s

theorem t2 : T2Space X where
  t2 x y h := by
    rcases s.cases x with rfl | ⟨r, a, rfl⟩
    · rcases s.cases y with rfl | ⟨t, b, rfl⟩
      · exact (h rfl).elim
      exact ⟨_, _, (s.closed_pt t b).isOpen_compl, s.isolated t b, h, rfl, disjoint_compl_left⟩
    exact ⟨_, _, s.isolated r a, (s.closed_pt r a).isOpen_compl, rfl, Ne.symm h,
      disjoint_compl_right⟩

variable [Infinite A]

theorem character_eq (ha : #A ≤ 𝔠) : character X = dominatingReal := by
  have hk := aleph0_le_continuum.trans continuum_lt_dominatingReal.le
  apply le_antisymm
  · rw [character_le_iff hk]
    intro x
    rcases s.cases x with rfl | ⟨r, a, rfl⟩
    · obtain ⟨F, hf, hb⟩ := exists_cofinal_finset ha
      refine ⟨s.basic '' F, ?_, ?_, mk_image_le.trans hb⟩
      · rintro _ ⟨g, _, rfl⟩
        exact ⟨s.basic_open g, s.vertex_mem g⟩
      intro U hu hv
      have h := s.isOpen_iff.mp hu hv
      obtain ⟨g, hg, hle⟩ := hf (fun r ↦ (h r).toFinset)
      refine ⟨s.basic g, mem_image_of_mem _ hg, ?_⟩
      intro y hy
      rcases s.cases y with rfl | ⟨r, a, rfl⟩
      · exact hv
      by_contra hn
      exact s.pt_mem.mp hy (hle r ((h r).mem_toFinset.mpr hn))
    exact ⟨{{s.pt r a}}, by simpa using s.isolated r a,
      fun _ _ hx ↦ ⟨_, mem_singleton _, singleton_subset_iff.mpr hx⟩,
      (le_aleph0_iff_set_countable.mpr (countable_singleton _)).trans hk⟩
  obtain ⟨B, ho, hr, hb⟩ := exists_nhds_basis_mk_eq_localCharacter s.vertex
  let outside (U : B) (r : ℝ) :=
    (s.isOpen_iff.mp (ho U.val U.property).1 (ho U.val U.property).2 r).toFinset
  refine (dominatingReal_le_of_finset (F := range outside) ?_).trans
    (mk_range_le.trans (hb.trans_le (localCharacter_le_character s.vertex)))
  intro g
  obtain ⟨U, hu, hsub⟩ := hr _ (s.basic_open g) (s.vertex_mem g)
  refine ⟨_, mem_range_self (f := outside) ⟨U, hu⟩, fun r a ha' ↦ ?_⟩
  exact (Set.Finite.mem_toFinset _).mpr (fun hm ↦ s.pt_mem.mp (hsub hm) ha')

theorem cellularity_lower : 𝔠 ≤ cellularity X := by
  obtain ⟨a⟩ := (inferInstance : Nonempty A)
  rw [← mk_real]
  exact mk_le_cellularity_of_isolated (f := fun r ↦ s.pt r a)
    (fun _ _ h ↦ (s.inj h).1) (fun r ↦ s.isolated r a)

theorem extent_lower : 𝔠 ≤ extent X := by
  obtain ⟨a⟩ := (inferInstance : Nonempty A)
  let f := fun r ↦ s.pt r a
  have hi : Function.Injective f := fun _ _ h ↦ (s.inj h).1
  rw [← mk_real, ← mk_range_eq _ hi]
  apply mk_le_extent
  · rw [← isOpen_compl_iff, s.isOpen_iff]
    intro _ r
    refine (finite_singleton a).subset fun b hb ↦ ?_
    obtain ⟨t, ht⟩ : s.pt r b ∈ range f := of_not_not hb
    exact (s.inj ht.symm).2
  rw [isDiscrete_iff_forall_mem_exists_isOpen]
  rintro _ ⟨r, rfl⟩
  exact ⟨_, s.isolated r a, singleton_inter_of_mem (mem_range_self _)⟩

theorem pseudocharacter_eq : pseudocharacter X = #A := by
  classical
  let _ := s.t2
  have ha := aleph0_le_mk A
  apply le_antisymm
  · rw [pseudocharacter_le_iff ha]
    intro x
    rcases s.cases x with rfl | ⟨r, a, rfl⟩
    · let b (a : A) := s.basic (fun _ ↦ {a})
      refine ⟨range b, ?_, ?_, mk_range_le⟩
      · rintro _ ⟨a, rfl⟩
        exact s.basic_open _
      apply Subset.antisymm _ (singleton_subset_iff.mpr ?_)
      · intro y hy
        rcases s.cases y with rfl | ⟨r, a, rfl⟩
        · exact mem_singleton _
        exact (s.pt_mem.mp (mem_sInter.mp hy _ (mem_range_self (f := b) a))
          (Finset.mem_singleton_self _)).elim
      apply mem_sInter.mpr
      rintro _ ⟨a, rfl⟩
      exact s.vertex_mem _
    exact ⟨{{s.pt r a}}, by simpa using s.isolated r a, sInter_singleton _,
      (le_aleph0_iff_set_countable.mpr (countable_singleton _)).trans ha⟩
  have hk := aleph0_le_pseudocharacter X
  obtain ⟨B, ho, he, hb⟩ := (pseudocharacter_le_iff hk).mp le_rfl s.vertex
  have hv : s.vertex ∈ ⋂₀ B := he.symm ▸ mem_singleton _
  let D (U : B) := {a | s.pt 0 a ∉ U.val}
  have hf (U : B) : (D U).Finite :=
    s.isOpen_iff.mp (ho _ U.property) (mem_sInter.mp hv _ U.property) 0
  have hc : (univ : Set A) ⊆ ⋃ U : B, D U := by
    intro a _
    by_contra hn
    have h : s.pt 0 a ∈ ⋂₀ B := mem_sInter.mpr fun U hU ↦
      of_not_not fun ha ↦ hn (mem_iUnion.mpr ⟨⟨U, hU⟩, ha⟩)
    rw [he] at h
    exact s.ne 0 a h
  rw [← mk_univ]
  exact (mk_le_mk_of_subset hc).trans ((mk_iUnion_le _).trans ((mul_le_mul' hb
    (ciSup_le' fun U ↦ (le_aleph0_iff_set_countable.mpr (hf U).countable).trans hk)).trans_eq
    (mul_eq_self hk)))

omit [Infinite A] in
theorem adherent {r : ℝ} {f : ℕ → A} (hf : Function.Injective f) :
    s.vertex ∈ closure (range (s.pt r ∘ f)) := by
  apply mem_closure_iff.mpr
  intro U hu hv
  have ht := (s.isOpen_iff.mp hu hv r).preimage hf.injOn
  obtain ⟨n, hn⟩ := ht.exists_notMem
  exact ⟨_, of_not_not hn, mem_range_self n⟩

theorem piCharacter_bound : piCharacter X ≤ ℵ₀ := by
  apply piCharacter_le_of_closure le_rfl
  intro x hx
  rcases s.cases x with rfl | ⟨r, a, rfl⟩
  · let e := Infinite.natEmbedding A
    refine ⟨range (s.pt 0 ∘ e), mk_range_le.trans mk_nat.le, ?_, s.adherent e.injective⟩
    rintro _ ⟨n, rfl⟩
    exact s.isolated _ _
  exact (hx (s.isolated _ _)).elim

omit [Infinite A] in
theorem tightness_bound : tightness X ≤ ℵ₀ := by
  rw [tightness_le_iff le_rfl]
  intro U x hx
  by_cases hm : x ∈ U
  · exact ⟨{x}, singleton_subset_iff.mpr hm,
      le_aleph0_iff_set_countable.mpr (countable_singleton _), subset_closure (mem_singleton _)⟩
  rcases s.cases x with rfl | ⟨r, a, rfl⟩
  · obtain ⟨r, hr⟩ : ∃ r, {a | s.pt r a ∈ U}.Infinite := by
      by_contra! hn
      have ho : IsOpen Uᶜ := s.isOpen_iff.mpr fun _ r ↦ by
        simpa only [notMem_compl_iff] using hn r
      obtain ⟨_, h, h'⟩ := mem_closure_iff.mp hx _ ho hm
      exact h h'
    let _ := hr.to_subtype
    let e := Infinite.natEmbedding {a | s.pt r a ∈ U}
    let f := Subtype.val ∘ e
    refine ⟨range (s.pt r ∘ f), ?_, mk_range_le.trans mk_nat.le,
      s.adherent (Subtype.val_injective.comp e.injective)⟩
    rintro _ ⟨n, rfl⟩
    exact (e n).property
  obtain ⟨_, he, hu⟩ := mem_closure_iff.mp hx _ (s.isolated r a) (mem_singleton _)
  exact (hm ((mem_singleton_iff.mp he) ▸ hu)).elim

assert_standard_axioms character_eq
assert_standard_axioms pseudocharacter_eq

end Spokes

end TopologyByExample.Cardinals.Standard
