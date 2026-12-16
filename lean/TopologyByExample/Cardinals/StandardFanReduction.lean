/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Cardinals.StandardLimits
public import TopologyByExample.Cardinals.StandardMixedProducts
public import TopologyByExample.Cardinals.StandardPlank
public import TopologyByExample.Cardinals.StandardSequentialFan
import TopologyByExample.Crosswalk.AssertDecl
public import TopologyByExample.Operators.CorePowerTransfers
public import TopologyByExample.Operators.CoreProductTransfers
public import TopologyByExample.Spaces.CuratedPruningPass2Spaces
public import TopologyByExample.Spaces.NaturalsContinuumPower
public import TopologyByExample.Theorems.SparseTwin009

/-!
# `TopologyByExample.Cardinals.StandardFanReduction`

Sparse DAG bundle of 8 module(s) preserving tree sparsity for parallel builds.

This file was consolidated by Antigravity (Google's AI model) working under the
direction of David R. MacIver, who reviews it and is responsible for it.
-/

-- Source: TopologyByExample.Cardinals.StandardDominatingReal
section _Consolidated_001

/-!
# Cofinality of pointwise orders over the reals

The pointwise orders on families of natural numbers and on families of finite
subsets of an infinite set of size at most continuum have the same cofinality
when indexed by the reals. We use the closed discrete family of distance codes
to handle the passage from numbers to finite subsets.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

open Set Cardinal Topology

namespace TopologyByExample.Cardinals.Standard

/-- The cofinality of the pointwise order on natural-valued functions on the reals. -/
def dominatingReal : Cardinal.{0} :=
  sInf {κ | ∃ F : Set (ℝ → ℕ), IsCofinal F ∧ #F = κ}

theorem exists_dominatingReal : ∃ F : Set (ℝ → ℕ), IsCofinal F ∧ #F = dominatingReal :=
  show sInf {κ | ∃ F : Set (ℝ → ℕ), IsCofinal F ∧ #F = κ} ∈
    {κ | ∃ F : Set (ℝ → ℕ), IsCofinal F ∧ #F = κ} from
  csInf_mem ⟨_, univ, fun f ↦ ⟨f, mem_univ f, le_rfl⟩, rfl⟩

theorem dominatingReal_le {F : Set (ℝ → ℕ)} (h : IsCofinal F) : dominatingReal ≤ #F :=
  csInf_le' ⟨F, h, rfl⟩

theorem continuum_lt_dominatingReal : 𝔠 < dominatingReal := by
  obtain ⟨F, hf, he⟩ := exists_dominatingReal
  rw [← he, lt_iff_not_ge]
  intro h
  obtain ⟨e⟩ : #F ≤ #ℝ := h.trans_eq mk_real.symm
  let g (x : F) := x.val (e x) + 1
  obtain ⟨f, hF, hle⟩ := hf (Function.extend e g (fun _ ↦ 0))
  have hb := hle (e ⟨f, hF⟩)
  rw [e.injective.extend_apply] at hb
  exact Nat.not_succ_le_self _ hb

theorem dominatingReal_le_power : dominatingReal ≤ 2 ^ 𝔠 := by
  refine (dominatingReal_le (F := univ) (fun f ↦ ⟨f, mem_univ f, le_rfl⟩)).trans ?_
  rw [mk_univ, mk_arrow, lift_id, lift_id, mk_real, mk_nat]
  apply (power_le_power_right aleph0_le_continuum).trans_eq
  calc
    𝔠 ^ 𝔠 = (2 ^ ℵ₀ : Cardinal) ^ 𝔠 := by rw [two_power_aleph0]
    _ = 2 ^ 𝔠 := by rw [← power_mul, aleph0_mul_eq aleph0_le_continuum]

theorem dominatingReal_le_of_finset {A : Type} [Infinite A] {F : Set (ℝ → Finset A)}
    (h : IsCofinal F) : dominatingReal ≤ #F := by
  classical
  let e := Infinite.natEmbedding A
  let g (f : F) (t : ℝ) := ((f.val t).preimage e e.injective.injOn).sup id
  apply (dominatingReal_le (F := range g) ?_).trans mk_range_le
  intro k
  obtain ⟨f, hf, hle⟩ := h (fun t ↦ {e (k t)})
  refine ⟨_, mem_range_self (f := g) ⟨f, hf⟩, fun t ↦ ?_⟩
  exact Finset.le_sup (f := id) (Finset.mem_preimage.mpr
    (show e (k t) ∈ f t from hle t (Finset.mem_singleton_self _)))

open NaturalsContinuumPower

/-- A pointwise bound allows only finitely many members of the distance code. -/
theorem finite_distance_codes {A : Type} (e : A ↪ unitInterval) (g : unitInterval → ℕ) :
    {a | ∀ i, distanceCode (e a) i ≤ g i}.Finite := by
  have hc : IsCompact {x : unitInterval → ℕ | ∀ i, x i ≤ g i} :=
    isCompact_pi_infinite (s := fun i ↦ Iic (g i)) fun i ↦ (finite_Iic _).isCompact
  have hf := (hc.inter_right isClosed_range_distanceCode).finite
    (isDiscrete_range_distanceCode.mono inter_subset_right)
  exact (hf.preimage (distanceCode_injective.comp e.injective).injOn).subset
    (fun a ha ↦ ⟨ha, mem_range_self _⟩)

theorem exists_cofinal_finset {A : Type} (ha : #A ≤ 𝔠) :
    ∃ F : Set (ℝ → Finset A), IsCofinal F ∧ #F ≤ dominatingReal := by
  obtain ⟨e⟩ : #A ≤ #unitInterval := ha.trans_eq mk_unitInterval.symm
  obtain ⟨i⟩ : Nonempty ((ℝ × unitInterval) ≃ ℝ) := Cardinal.eq.mp (by
    rw [mk_prod, lift_id, lift_id, mk_real, mk_unitInterval, mul_eq_self aleph0_le_continuum])
  obtain ⟨F, hf, he⟩ := exists_dominatingReal
  let g (f : F) (t : ℝ) := (finite_distance_codes e (fun u ↦ f.val (i (t, u)))).toFinset
  refine ⟨range g, ?_, mk_range_le.trans_eq he⟩
  intro k
  obtain ⟨f, hF, hle⟩ := hf (fun r ↦ (k (i.symm r).1).sup
    (fun a ↦ distanceCode (e a) (i.symm r).2))
  refine ⟨_, mem_range_self (f := g) ⟨f, hF⟩, fun t a ha' ↦ ?_⟩
  apply (Set.Finite.mem_toFinset _).mpr
  intro u
  have hb := hle (i (t, u))
  simp only [i.symm_apply_apply] at hb
  exact (Finset.le_sup (f := fun a ↦ distanceCode (e a) u) ha').trans hb

assert_standard_axioms continuum_lt_dominatingReal
assert_standard_axioms dominatingReal_le_power
assert_standard_axioms exists_cofinal_finset

end TopologyByExample.Cardinals.Standard

end
end _Consolidated_001

-- Source: TopologyByExample.Cardinals.StandardSpokes
section _Consolidated_002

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

end
end _Consolidated_002

-- Source: TopologyByExample.Cardinals.StandardLargeFans
section _Consolidated_003

/-!
# Two sequential fans of size continuum and the real cofinite fan

The two descriptions of the sequential fan give the same spokes, indexed by
reals or by sequences of natural numbers. For the real cofinite fan, the roles
of the two real coordinates distinguish spokes from points within a spoke.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

open Set Cardinal Topology

namespace TopologyByExample.Cardinals.Standard

namespace LargeFans

/-- The real-indexed sequential fan. -/
def real : Spokes ContinuumSequentialFan ℕ where
  vertex := ContinuumSequentialFan.pt
  pt := ContinuumSequentialFan.leaf
  ne := by intro _ _; simp
  inj := by intro _ _ _ _ h; simpa using h
  cases x := by cases x <;> simp
  isOpen_iff := by
    intro U
    constructor
    · intro ho hv r
      obtain ⟨f, hf⟩ := ho hv
      exact (finite_Iio (f r)).subset fun n hn ↦ lt_of_not_ge fun h ↦ hn (hf r n h)
    intro h hv
    choose f hf using fun r ↦ (h hv r).bddAbove
    refine ⟨fun r ↦ f r + 1, fun r n hn ↦ ?_⟩
    by_contra h'
    exact Nat.not_le_of_gt hn (hf r h')

open CoreProductTransfers.ContinuumSequentialFan in
/-- The sequential fan indexed by sequences of natural numbers. -/
def seq : Spokes CoreProductTransfers.ContinuumSequentialFan ℕ := by
  let e : ℝ ≃ (ℕ → ℕ) := Classical.choice (Cardinal.eq.mp (by
    rw [mk_real, mk_arrow, lift_id, mk_nat, aleph0_power_aleph0]))
  refine ⟨vertex, fun r ↦ pt (e r), fun _ _ ↦ pt_ne_vertex _ _, ?_, ?_, ?_⟩
  · intro r n s m h
    exact ⟨e.injective (pt_inj.mp h).1, (pt_inj.mp h).2⟩
  · rintro (_ | ⟨f, n⟩)
    · exact Or.inl rfl
    exact Or.inr ⟨e.symm f, n, by rw [e.apply_symm_apply]; rfl⟩
  intro U
  rw [isOpen_iff]
  refine ⟨fun ho hv r ↦ ho hv (e r), fun ho hv f ↦ ?_⟩
  simpa using ho hv (e.symm f)

open CorePowerTransfers.RealCofiniteFan in
/-- The cofinite fan indexed by reals. -/
def cofinite : Spokes CorePowerTransfers.RealCofiniteFan ℝ where
  vertex := vertex
  pt r a := pt a r
  ne := by intro _ _; simp
  inj := fun h ↦ (CorePowerTransfers.RealCofiniteFan.pt.inj h).symm
  cases x := by
    cases x with
    | vertex => exact Or.inl rfl
    | pt x y => exact Or.inr ⟨y, x, rfl⟩
  isOpen_iff := Iff.rfl

theorem real_character : character ContinuumSequentialFan = dominatingReal :=
  real.character_eq (mk_nat.trans_le aleph0_le_continuum)

theorem real_cellularity : 𝔠 ≤ cellularity ContinuumSequentialFan := real.cellularity_lower

theorem real_extent : 𝔠 ≤ extent ContinuumSequentialFan := real.extent_lower

theorem real_piCharacter : piCharacter ContinuumSequentialFan ≤ ℵ₀ :=
  real.piCharacter_bound

theorem real_pseudocharacter : pseudocharacter ContinuumSequentialFan = ℵ₀ :=
  real.pseudocharacter_eq.trans mk_nat

theorem real_tightness : tightness ContinuumSequentialFan ≤ ℵ₀ := real.tightness_bound

/-- The continuum fan has the Hausdorff separation of the spoke construction. -/
instance : T2Space CoreProductTransfers.ContinuumSequentialFan := seq.t2

theorem seq_character : character CoreProductTransfers.ContinuumSequentialFan = dominatingReal :=
  seq.character_eq (mk_nat.trans_le aleph0_le_continuum)

theorem seq_cellularity :
    𝔠 ≤ cellularity CoreProductTransfers.ContinuumSequentialFan := seq.cellularity_lower

theorem seq_extent : 𝔠 ≤ extent CoreProductTransfers.ContinuumSequentialFan := seq.extent_lower

theorem seq_piCharacter : piCharacter CoreProductTransfers.ContinuumSequentialFan ≤ ℵ₀ :=
  seq.piCharacter_bound

theorem cofinite_character : character CorePowerTransfers.RealCofiniteFan = dominatingReal :=
  cofinite.character_eq (mk_real.le)

theorem cofinite_cellularity :
    𝔠 ≤ cellularity CorePowerTransfers.RealCofiniteFan := cofinite.cellularity_lower

theorem cofinite_extent : 𝔠 ≤ extent CorePowerTransfers.RealCofiniteFan := cofinite.extent_lower

theorem cofinite_piCharacter : piCharacter CorePowerTransfers.RealCofiniteFan ≤ ℵ₀ :=
  cofinite.piCharacter_bound

theorem cofinite_pseudocharacter : pseudocharacter CorePowerTransfers.RealCofiniteFan = 𝔠 :=
  cofinite.pseudocharacter_eq.trans mk_real

assert_standard_axioms real_character
assert_standard_axioms seq_character
assert_standard_axioms cofinite_character

end LargeFans

end TopologyByExample.Cardinals.Standard

end
end _Consolidated_003

-- Source: TopologyByExample.Cardinals.StandardBoundingStar
section _Consolidated_004

/-!
# The size of unbounded subfamilies

The cardinal 𝔟* of Eda, Kada and Yuasa measures how far one must thin an
arbitrary unbounded family in the eventual domination order to obtain a small
unbounded subfamily. It lies between the bounding and dominating numbers.

## References

* K. Eda, M. Kada and Y. Yuasa, *The tightness about sequential fans and
  combinatorial properties*, Definition 1.2 and Theorem 1.4(1),
  https://doi.org/10.2969/jmsj/04910181.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

open Set Cardinal

namespace TopologyByExample.Cardinals.Standard

open CardinalCharacteristics Filter

/-- The least cardinal λ such that each unbounded family of functions on the naturals
has an unbounded subfamily of cardinality at most λ. -/
def boundingStar : Cardinal.{0} :=
  sInf {κ | ∀ F : Set (ℕ → ℕ), IsUnbounded F → ∃ G ⊆ F, IsUnbounded G ∧ #G ≤ κ}

theorem boundingStar_le {κ : Cardinal.{0}} (h : ∀ F : Set (ℕ → ℕ), IsUnbounded F →
    ∃ G ⊆ F, IsUnbounded G ∧ #G ≤ κ) : boundingStar ≤ κ :=
  csInf_le' h

theorem exists_unbounded_subset {F : Set (ℕ → ℕ)} (h : IsUnbounded F) :
    ∃ G ⊆ F, IsUnbounded G ∧ #G ≤ boundingStar := by
  have he : boundingStar ∈ {κ | ∀ U : Set (ℕ → ℕ), IsUnbounded U →
      ∃ G ⊆ U, IsUnbounded G ∧ #G ≤ κ} :=
    csInf_mem ⟨_, fun U hu ↦ ⟨U, Subset.rfl, hu, mk_set_le U⟩⟩
  exact he F h

theorem boundingNumber_le_boundingStar : boundingNumber ≤ boundingStar := by
  obtain ⟨_, _, hu, hb⟩ := exists_unbounded_subset isUnbounded_univ
  exact hu.boundingNumber_le.trans hb

theorem aleph_one_le_boundingStar : ℵ₁ ≤ boundingStar :=
  aleph_one_le_boundingNumber.trans boundingNumber_le_boundingStar

theorem boundingStar_le_dominatingNumber : boundingStar ≤ dominatingNumber := by
  apply boundingStar_le
  intro F hf
  obtain ⟨D, hd, he⟩ := exists_dominating_cardinal_eq
  have hex (d : D) : ∃ f ∈ F, ¬ f ≤ᶠ[atTop] d.val := by
    by_contra! hn
    exact hf ⟨d.val, hn⟩
  choose f hf' hn using hex
  refine ⟨range f, range_subset_iff.mpr hf', ?_, mk_range_le.trans_eq he⟩
  rintro ⟨g, h⟩
  obtain ⟨d, hD, hg⟩ := hd g
  exact hn ⟨d, hD⟩ ((h _ (mem_range_self (⟨d, hD⟩ : D))).trans hg)

assert_standard_axioms aleph_one_le_boundingStar
assert_standard_axioms boundingStar_le_dominatingNumber

end TopologyByExample.Cardinals.Standard

end
end _Consolidated_004

-- Source: TopologyByExample.Cardinals.StandardFanTightness
section _Consolidated_005

/-!
# Tightness of a product of sequential fans

The product of the countable fan with the fan of size continuum has
tightness 𝔟*. An unbounded family gives a test set for the lower bound.
For the upper bound, we use a sequence of points for each proposed eventual
bound to obtain a small set retaining the pair of vertices in its closure.

## References

* K. Eda, M. Kada and Y. Yuasa, *The tightness about sequential fans and
  combinatorial properties*, Theorem 2.2, https://doi.org/10.2969/jmsj/04910181.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

open Set Cardinal Topology

namespace TopologyByExample.Cardinals.Standard

namespace FanProduct

open Filter CardinalCharacteristics

private abbrev Y := CoreProductTransfers.ContinuumSequentialFan
private abbrev X := SequentialFan × Y
private abbrev vertex := (SequentialFan.vertex, CoreProductTransfers.ContinuumSequentialFan.vertex)
private abbrev left := SequentialFan.pt
private abbrev right := CoreProductTransfers.ContinuumSequentialFan.pt

private def Fits (p : X) (k m : ℕ) (a : ℕ → ℕ) (n : ℕ) : Prop :=
  (p.1 = vertex.1 ∨ p.1 = left k m) ∧ (p.2 = vertex.2 ∨ p.2 = right a n)

private theorem fits_pt {a b : ℕ → ℕ} {k m n r s t : ℕ}
    (h : Fits (left k m, right a n) r s b t) : k = r ∧ m = s ∧ a = b ∧ n = t := by
  obtain ⟨rfl, rfl⟩ :=
    SequentialFan.pt_inj.mp (h.1.resolve_left (SequentialFan.pt_ne_vertex k m))
  exact ⟨rfl, rfl, CoreProductTransfers.ContinuumSequentialFan.pt_inj.mp
    (h.2.resolve_left (CoreProductTransfers.ContinuumSequentialFan.pt_ne_vertex _ _))⟩

private theorem closure_iff {A : Set X} :
    vertex ∈ closure A ↔ ∀ (h : ℕ → ℕ) (H : (ℕ → ℕ) → ℕ),
      ∃ (p : X) (_ : p ∈ A) (k m : ℕ) (a : ℕ → ℕ) (n : ℕ),
        h k ≤ m ∧ H a ≤ n ∧ Fits p k m a n := by
  rw [mem_closure_iff]
  constructor
  · intro hc h H
    let U := {x | ∃ k m, h k ≤ m ∧ (x = vertex.1 ∨ x = left k m)}
    let V := {y | ∃ a n, H a ≤ n ∧ (y = vertex.2 ∨ y = right a n)}
    have hu : IsOpen U := SequentialFan.isOpen_iff.mpr fun _ k ↦
      (finite_Iio (h k)).subset fun m hm ↦ lt_of_not_ge fun he ↦
        hm ⟨k, m, he, Or.inr rfl⟩
    have hv : IsOpen V := CoreProductTransfers.ContinuumSequentialFan.isOpen_iff.mpr
      fun _ a ↦ (finite_Iio (H a)).subset fun n hn ↦ lt_of_not_ge fun he ↦
        hn ⟨a, n, he, Or.inr rfl⟩
    obtain ⟨p, ⟨⟨k, m, hm, hx⟩, a, n, hn, hy⟩, hp⟩ := hc _ (hu.prod hv)
      ⟨⟨0, h 0, le_rfl, Or.inl rfl⟩, 0, H 0, le_rfl, Or.inl rfl⟩
    exact ⟨p, hp, k, m, a, n, hm, hn, hx, hy⟩
  intro ht W hw hw'
  obtain ⟨U, V, hu, hv, hU, hV, hs⟩ := isOpen_prod_iff.mp hw _ _ hw'
  choose f hf using fun k ↦ (SequentialFan.isOpen_iff.mp hu hU k).bddAbove
  choose g hg using fun a ↦
    (CoreProductTransfers.ContinuumSequentialFan.isOpen_iff.mp hv hV a).bddAbove
  obtain ⟨p, hp, k, m, a, n, hm, hn, hx, hy⟩ := ht (fun k ↦ f k + 1) (fun a ↦ g a + 1)
  refine ⟨p, hs ⟨?_, ?_⟩, hp⟩
  · rcases hx with he | he
    · exact he.symm ▸ hU
    rw [he]
    exact of_not_not fun h ↦ Nat.not_le_of_gt hm (hf k h)
  rcases hy with he | he
  · exact he.symm ▸ hV
  rw [he]
  exact of_not_not fun h ↦ Nat.not_le_of_gt hn (hg a h)

private theorem escapes {F : Set (ℕ → ℕ)} (h : IsUnbounded F) (f : ℕ → ℕ) :
    ∃ g ∈ F, ∀ m, ∃ n ≥ m, f n < g n := by
  by_contra! hn
  apply h
  refine ⟨f, fun g hg ↦ ?_⟩
  obtain ⟨m, hm⟩ := hn g hg
  exact eventually_atTop.mpr ⟨m, hm⟩

private theorem lower : boundingStar ≤ tightness X := by
  apply boundingStar_le
  intro F hf
  let A : Set X := {p | ∃ f ∈ F, ∃ k, p = (left k (f k), right f k)}
  have hv : vertex ∈ closure A := by
    rw [closure_iff]
    intro h H
    obtain ⟨f, hF, he⟩ := escapes hf h
    obtain ⟨k, hk, hle⟩ := he (H f)
    exact ⟨_, ⟨f, hF, k, rfl⟩, k, f k, f, k, hle.le, hk, Or.inr rfl, Or.inr rfl⟩
  obtain ⟨B, hB, hb, hvB⟩ := (tightness_le_iff (aleph0_le_tightness X)).mp le_rfl A _ hv
  choose f hf' k he using fun p : B ↦ show ∃ f ∈ F, ∃ k,
    p.val = (left k (f k), right f k) from hB p.property
  refine ⟨range f, range_subset_iff.mpr hf', ?_, mk_range_le.trans hb⟩
  rintro ⟨g, hg⟩
  have hcut (a : ℕ → ℕ) : ∃ N, ∀ n ≥ N, a ∈ range f → a n ≤ g n := by
    by_cases ha : a ∈ range f
    · obtain ⟨N, hN⟩ := eventually_atTop.mp (hg a ha)
      exact ⟨N, fun n hn _ ↦ hN n hn⟩
    exact ⟨0, fun _ _ h ↦ (ha h).elim⟩
  choose H hH using hcut
  obtain ⟨p, hp, i, m, a, n, hm, hn, hfit⟩ :=
    closure_iff.mp hvB (fun i ↦ g i + 1) H
  let b : B := ⟨p, hp⟩
  have he' : p = (left (k b) (f b (k b)), right (f b) (k b)) := he b
  rw [he'] at hfit
  obtain ⟨rfl, rfl, rfl, rfl⟩ := fits_pt hfit
  exact Nat.not_le_of_gt hm (hH _ _ hn (mem_range_self _))

/-! For the reverse bound a point with one isolated coordinate is immediate. -/

private theorem isolated_left {U V : Type} [TopologicalSpace U] [TopologicalSpace V]
    {x : U} {y : V} {A : Set (U × V)} (hx : IsOpen ({x} : Set U))
    (ht : tightness V ≤ ℵ₀) (ha : (x, y) ∈ closure A) :
    ∃ B ⊆ A, #B ≤ boundingStar ∧ (x, y) ∈ closure B := by
  have hc : y ∈ closure {z | (x, z) ∈ A} := by
    rw [mem_closure_iff]
    intro W hw hy
    obtain ⟨⟨u, v⟩, ⟨hu, hv⟩, hp⟩ := mem_closure_iff.mp ha _ (hx.prod hw)
      ⟨mem_singleton x, hy⟩
    change u = x at hu
    subst u
    exact ⟨v, hv, hp⟩
  obtain ⟨D, hd, hb, hc'⟩ := (tightness_le_iff le_rfl).mp ht _ _ hc
  refine ⟨Prod.mk x '' D, image_subset_iff.mpr hd,
    mk_image_le.trans (hb.trans (aleph0_lt_aleph_one.le.trans aleph_one_le_boundingStar)), ?_⟩
  exact image_closure_subset_closure_image (continuous_const.prodMk continuous_id)
    (mem_image_of_mem (Prod.mk x) hc')

private theorem isolated_right {x : SequentialFan} {y : Y} {A : Set X}
    (hy : IsOpen ({y} : Set Y)) (ha : (x, y) ∈ closure A) :
    ∃ B ⊆ A, #B ≤ boundingStar ∧ (x, y) ∈ closure B := by
  let B := A ∩ Prod.snd ⁻¹' {y}
  have hs : B ⊆ range (fun z : SequentialFan ↦ (z, y)) := by
    rintro ⟨u, v⟩ h
    exact ⟨u, Prod.ext rfl (mem_singleton_iff.mp h.2).symm⟩
  refine ⟨B, inter_subset_left, (mk_le_mk_of_subset hs).trans (mk_range_le.trans
    (mk_le_aleph0.trans (aleph0_lt_aleph_one.le.trans aleph_one_le_boundingStar))), ?_⟩
  rw [mem_closure_iff]
  intro W hw hp
  obtain ⟨p, ⟨h, h'⟩, hA⟩ := mem_closure_iff.mp ha _ (hw.inter (hy.preimage continuous_snd))
    ⟨hp, mem_singleton y⟩
  exact ⟨p, h, hA, h'⟩

private def Escaping (A : Set X) (h : ℕ → ℕ) (a : ℕ → ℕ) : Prop :=
  ∀ i : ℕ, ∃ (p : X) (_ : p ∈ A) (k m n : ℕ), i ≤ k ∧ i ≤ n ∧ h k < m ∧ Fits p k m a n

/-- Unless a single first spoke gives a countable witness, points with both
spoke index on the left and height on the right arbitrarily large can be
found at a common label on the right. -/
private theorem select {A : Set X} (ha : vertex ∈ closure A) :
    (∃ B ⊆ A, #B ≤ boundingStar ∧ vertex ∈ closure B) ∨
      ∀ h, ∃ a, Escaping A h a := by
  by_cases he : ∃ k, ∀ M : ℕ, ∃ a, ∀ N : ℕ, ∃ (p : X) (_ : p ∈ A) (m n : ℕ),
      M ≤ m ∧ N ≤ n ∧ Fits p k m a n
  · left
    obtain ⟨k, hk⟩ := he
    choose a p hp m n hm hn hf using hk
    let g := fun q : ℕ × ℕ ↦ p q.1 q.2
    refine ⟨range g, range_subset_iff.mpr fun q ↦ hp _ _, mk_range_le.trans
      (mk_le_aleph0.trans (aleph0_lt_aleph_one.le.trans aleph_one_le_boundingStar)), ?_⟩
    rw [closure_iff]
    intro h H
    let M := h k
    let N := H (a M)
    exact ⟨_, mem_range_self (f := g) (M, N), k, _, a M, _, hm M N, hn M N, hf M N⟩
  right
  push Not at he
  choose M N he' using he
  intro h
  by_contra! hn
  unfold Escaping at hn
  push Not at hn
  choose i hi using hn
  let H (a : ℕ → ℕ) := max (i a) ((Finset.range (i a)).sup fun k ↦ N k a)
  obtain ⟨p, hp, k, m, a, n, hm, hN, hf⟩ := closure_iff.mp ha
    (fun k ↦ max (M k) (h k + 1)) H
  rcases le_or_gt (i a) k with hk | hk
  · exact hi a p hp k m n hk ((le_max_left _ _).trans hN)
      ((le_max_right _ _).trans hm) hf
  have hle : N k a ≤ H a := (Finset.le_sup (f := fun k ↦ N k a)
    (Finset.mem_range.mpr hk)).trans (le_max_right _ _)
  exact he' k a p hp m n ((le_max_left _ _).trans hm) (hle.trans hN) hf

private def stages (k : ℕ → ℕ) (j : ℕ) : Finset ℕ :=
  (Finset.range (j + 1)).filter fun i ↦ k i = j

/-- Each function records the highest left value visited at each left spoke. -/
private def codes (A : Set X) : Set (ℕ → ℕ) :=
  {f | ∃ (a : ℕ → ℕ) (p : ℕ → X) (k m n : ℕ → ℕ), (∀ i, p i ∈ A) ∧
    (∀ i, i ≤ n i) ∧ (∀ i, Fits (p i) (k i) (m i) a (n i)) ∧
    ∀ j, f j = (stages k j).sup m}

private theorem unbounded {A : Set X} (h : ∀ g, ∃ a, Escaping A g a) :
    IsUnbounded (codes A) := by
  rintro ⟨g, hg⟩
  obtain ⟨a, ha⟩ := h g
  unfold Escaping at ha
  choose p hp k m n hk hn hm hf using ha
  let f (j : ℕ) := (stages k j).sup m
  obtain ⟨i, hi⟩ := eventually_atTop.mp
    (hg f ⟨a, p, k, m, n, hp, hn, hf, fun _ ↦ rfl⟩)
  have hs : i ∈ stages k (k i) := Finset.mem_filter.mpr
    ⟨Finset.mem_range.mpr (Nat.lt_succ_of_le (hk i)), rfl⟩
  exact (hm i).not_ge ((Finset.le_sup (f := m) hs).trans (hi _ (hk i)))

private theorem upper : tightness X ≤ boundingStar := by
  have hk := aleph0_lt_aleph_one.le.trans aleph_one_le_boundingStar
  rw [tightness_le_iff hk]
  rintro A ⟨x, y⟩ ha
  by_cases hx : x = vertex.1
  · by_cases hy : y = vertex.2
    · subst x y
      rcases select ha with hs | hs
      · exact hs
      obtain ⟨G, hG, hu, hb⟩ := exists_unbounded_subset (unbounded hs)
      have hc (f : G) : f.val ∈ codes A := hG f.property
      unfold codes at hc
      simp only [mem_ofPred_eq] at hc
      choose a p k m n hp hn hf he using hc
      let D := range (fun t : G × ℕ ↦ p t.1 t.2)
      refine ⟨D, range_subset_iff.mpr (fun t ↦ hp _ _), mk_range_le.trans ?_, ?_⟩
      · rw [mk_prod, lift_id, lift_id, mk_nat]
        exact (mul_le_mul' hb hk).trans_eq (mul_eq_self hk)
      rw [closure_iff]
      intro h H
      obtain ⟨g, hg, hg'⟩ := escapes hu h
      let f : G := ⟨g, hg⟩
      obtain ⟨j, hj, hj'⟩ := hg' ((Finset.range (H (a f))).sup (k f) + 1)
      change h j < f.val j at hj'
      rw [he f j] at hj'
      obtain ⟨i, hi, hm⟩ := Finset.lt_sup_iff.mp hj'
      have hki := (Finset.mem_filter.mp hi).2
      have hle : H (a f) ≤ i := by
        by_contra! hlt
        have h' := Finset.le_sup (f := k f) (Finset.mem_range.mpr hlt)
        exact Nat.not_le_of_gt hj (hki ▸ h')
      refine ⟨p f i, mem_range_self (f := fun t : G × ℕ ↦ p t.1 t.2) (f, i), k f i,
        m f i, a f, n f i, ?_, hle.trans (hn f i), hf f i⟩
      rw [hki]
      exact hm.le
    obtain ⟨r, b, he⟩ := (LargeFans.seq.cases y).resolve_left (by
      intro h
      apply hy
      rw [h]
      rfl)
    exact isolated_right (he.symm ▸ LargeFans.seq.isolated r b) ha
  exact isolated_left (SequentialFan.isOpen_singleton_of_ne hx) LargeFans.seq.tightness_bound ha

/-- The Eda–Kada–Yuasa formula for the countable fan times the continuum fan. -/
theorem tightness_eq : tightness (SequentialFan × CoreProductTransfers.ContinuumSequentialFan) =
    boundingStar :=
  le_antisymm upper lower

assert_standard_axioms tightness_eq

end FanProduct

end TopologyByExample.Cardinals.Standard

end
end _Consolidated_005

-- Source: TopologyByExample.Cardinals.StandardFanProducts
section _Consolidated_006

/-!
# Products and countable powers of fans

A countable power retains countable π-character, as finite intersections of
inverse images of local π-bases supply a local π-base in the product. The
constant sequences form a closed copy of each Hausdorff factor.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

open Set Cardinal Topology

namespace TopologyByExample.Cardinals.Standard

/-- Countable π-character passes to countable products. -/
theorem piCharacter_countable_product {I : Type} [Countable I] {X : I → Type}
    [∀ i, TopologicalSpace (X i)] (h : ∀ i, piCharacter (X i) ≤ ℵ₀) :
    piCharacter (∀ i, X i) ≤ ℵ₀ := by
  classical
  rw [piCharacter_le_iff le_rfl]
  intro x
  choose B hb hk using fun i ↦ (piCharacter_le_iff le_rfl).mp (h i) (x i)
  let _ : ∀ i, Countable (B i) := fun i ↦ (le_aleph0_iff_set_countable.mp (hk i)).to_subtype
  let J := Σ i, B i
  let C (p : J) := {z : ∀ i, X i | z p.1 ∈ p.2.val}
  let F (S : Finset J) := ⋂ p ∈ S, C p
  refine ⟨{U ∈ range F | U.Nonempty}, ⟨?_, ?_⟩,
    (mk_le_mk_of_subset (sep_subset _ _)).trans (mk_range_le.trans mk_le_aleph0)⟩
  · rintro _ ⟨⟨S, rfl⟩, hn⟩
    exact ⟨isOpen_biInter_finset fun p _ ↦
      ((hb p.1).1 _ p.2.property).1.preimage (continuous_apply p.1), hn⟩
  intro W hw hx
  obtain ⟨S, V, hv, hs⟩ := isOpen_pi_iff.mp hw x hx
  choose b hB hsub using fun i : S ↦
    (hb i).2 _ (hv i i.property).1 (hv i i.property).2
  let g (i : S) : J := ⟨i.val, b i, hB i⟩
  refine ⟨_, ⟨mem_range_self (f := F) (Finset.univ.image g), ?_⟩, ?_⟩
  · choose y hy using fun i : S ↦ ((hb i).1 _ (hB i)).2
    refine ⟨fun i ↦ if hi : i ∈ S then y ⟨i, hi⟩ else x i, mem_iInter₂.mpr ?_⟩
    intro p hp
    obtain ⟨i, _, rfl⟩ := Finset.mem_image.mp hp
    simpa [C, g, i.property] using hy i
  intro z hz
  apply hs
  intro i hi
  exact hsub ⟨i, hi⟩ (mem_iInter₂.mp hz _ (Finset.mem_image_of_mem g
    (Finset.mem_univ (⟨i, hi⟩ : S))))

namespace FanProduct

open CardinalCharacteristics CorePowerTransfers LargeFans

private abbrev YFan := CoreProductTransfers.ContinuumSequentialFan

theorem character_eq : character (SequentialFan × CoreProductTransfers.ContinuumSequentialFan) =
    dominatingReal := by
  rw [character_prod, Fan.character_eq, seq_character, max_eq_right
    (dominatingNumber_le_continuum.trans continuum_lt_dominatingReal.le)]

theorem cellularity_lower :
    𝔠 ≤ cellularity (SequentialFan × CoreProductTransfers.ContinuumSequentialFan) :=
  seq_cellularity.trans (cellularity_le_of_continuous_surjective continuous_snd Prod.snd_surjective)

theorem extent_lower :
    𝔠 ≤ extent (SequentialFan × CoreProductTransfers.ContinuumSequentialFan) := by
  have hc : IsClosedEmbedding (Prod.mk (β := YFan) SequentialFan.vertex) := by
    refine ⟨isEmbedding_prodMkRight _, ?_⟩
    have he : range (Prod.mk (β := YFan) SequentialFan.vertex) =
        Prod.fst ⁻¹' {SequentialFan.vertex} :=
      Set.ext fun p ↦ ⟨by rintro ⟨_, rfl⟩; rfl, fun h ↦
        ⟨p.2, Prod.ext (mem_singleton_iff.mp h).symm rfl⟩⟩
    rw [he]
    exact isClosed_singleton.preimage continuous_fst
  exact seq_extent.trans (extent_le_of_isClosedEmbedding hc)

theorem piCharacter_bound :
    piCharacter (SequentialFan × CoreProductTransfers.ContinuumSequentialFan) ≤ ℵ₀ := by
  apply piCharacter_prod_le _ seq_piCharacter
  apply piCharacter_le_of_closure le_rfl
  intro x _
  refine ⟨{SequentialFan.vertex}ᶜ, mk_le_aleph0,
    fun _ h ↦ SequentialFan.isOpen_singleton_of_ne h, ?_⟩
  by_cases he : x = SequentialFan.vertex
  · rw [he, mem_closure_iff]
    intro U hu hv
    obtain ⟨n, hn⟩ := (SequentialFan.isOpen_iff.mp hu hv 0).exists_notMem
    exact ⟨_, of_not_not hn, SequentialFan.pt_ne_vertex 0 n⟩
  exact subset_closure he

theorem pseudocharacter_eq :
    pseudocharacter (SequentialFan × CoreProductTransfers.ContinuumSequentialFan) = ℵ₀ := by
  rw [pseudocharacter_eq_aleph0_iff]
  rintro ⟨x, y⟩
  have hx : IsGδ ({x} : Set SequentialFan) := by
    simpa using (Set.to_countable ({x}ᶜ : Set SequentialFan)).isGδ_compl
  have hy := pseudocharacter_eq_aleph0_iff.mp (seq.pseudocharacter_eq.trans mk_nat) y
  rw [← singleton_prod_singleton]
  exact (hx.preimage continuous_fst).inter (hy.preimage continuous_snd)

theorem character_power : dominatingReal ≤ character (ℕ → RealCofiniteFan) :=
  cofinite_character.ge.trans (character_le_inducing isEmbedding_const_nat.isInducing)

theorem weight_power : weight (ℕ → RealCofiniteFan) ≤ dominatingReal := by
  have hk := aleph0_le_continuum.trans continuum_lt_dominatingReal.le
  apply weight_power_le (mk_nat.trans_le hk)
  apply (weight_le_max_card_character _).trans
  refine max_le ((card_le_iff hk).mpr ?_) cofinite_character.le
  let e : RealCofiniteFan → Option (ℝ × ℝ)
    | .vertex => none
    | .pt x y => some (x, y)
  have hi : Function.Injective e := by rintro (_ | ⟨_, _⟩) (_ | ⟨_, _⟩) <;> simp [e]
  apply (mk_le_of_injective hi).trans
  rw [mk_option, mk_prod, lift_id, mk_real, mul_eq_self aleph0_le_continuum,
    add_one_eq aleph0_le_continuum]
  exact continuum_lt_dominatingReal.le

theorem cellularity_power : 𝔠 ≤ cellularity (ℕ → RealCofiniteFan) :=
  cofinite_cellularity.trans (cellularity_le_of_continuous_surjective
    (continuous_apply 0) (fun x ↦ ⟨fun _ ↦ x, rfl⟩))

theorem extent_power : 𝔠 ≤ extent (ℕ → RealCofiniteFan) := by
  let _ := LargeFans.cofinite.t2
  have hc : IsClosedEmbedding (Function.const ℕ (α := RealCofiniteFan)) := by
    refine ⟨isEmbedding_const_nat, ?_⟩
    have he : range (Function.const ℕ (α := RealCofiniteFan)) =
        ⋂ i : ℕ, {z : ℕ → RealCofiniteFan | z i = z 0} := by
      ext z
      rw [mem_iInter]
      exact ⟨by rintro ⟨_, rfl⟩ _; rfl, fun h ↦ ⟨z 0, funext fun i ↦ (h i).symm⟩⟩
    rw [he]
    exact isClosed_iInter fun i ↦ isClosed_eq (continuous_apply i) (continuous_apply 0)
  exact cofinite_extent.trans (extent_le_of_isClosedEmbedding hc)

theorem pseudocharacter_power : 𝔠 ≤ pseudocharacter (ℕ → RealCofiniteFan) := by
  let _ := LargeFans.cofinite.t2
  exact cofinite_pseudocharacter.ge.trans (pseudocharacter_le_injection
    isEmbedding_const_nat.continuous isEmbedding_const_nat.injective)

theorem piCharacter_power : piCharacter (ℕ → RealCofiniteFan) ≤ ℵ₀ :=
  piCharacter_countable_product (fun _ ↦ cofinite_piCharacter)

assert_standard_axioms piCharacter_power
assert_standard_axioms character_eq

end FanProduct

end TopologyByExample.Cardinals.Standard

end
end _Consolidated_006

-- Source: TopologyByExample.Cardinals.StandardCofiniteFan
section _Consolidated_007

/-!
# Sequential fans inside the real cofinite fan

An injection of the spoke labels into the reals gives a closed embedding
of each sequential fan into the real cofinite fan, using natural numbers
as positions. Thus the product giving 𝔟* as its tightness embeds in the
countable power of the real cofinite fan.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

open Set Cardinal Topology

namespace TopologyByExample.Cardinals.Standard

namespace FanProduct

open CorePowerTransfers RealCofiniteFan

private theorem embeds {X I : Type} [TopologicalSpace X]
    (v : X) (p : I → ℕ → X) (hc : ∀ x, x = v ∨ ∃ i n, x = p i n)
    (ho : ∀ U : Set X, IsOpen U ↔ (v ∈ U → ∀ i, {n | p i n ∉ U}.Finite))
    (e : I ↪ ℝ) (f : X → RealCofiniteFan) (hv : f v = RealCofiniteFan.vertex)
    (hp : ∀ i n, f (p i n) = pt (n : ℝ) (e i)) : IsEmbedding f := by
  suffices IsClosedEmbedding f from this.isEmbedding
  apply IsClosedEmbedding.of_continuous_injective_isClosedMap
  · rw [continuous_def]
    intro U hu
    rw [ho]
    intro hx i
    have hf : {x | pt x (e i) ∉ U}.Finite := hu (hv ▸ (show f v ∈ U from hx)) (e i)
    refine (hf.preimage (Nat.cast_injective (R := ℝ)).injOn).subset ?_
    intro n hn
    exact fun h ↦ hn (show f (p i n) ∈ U by rw [hp]; exact h)
  · intro x y h
    rcases hc x with rfl | ⟨i, n, rfl⟩ <;> rcases hc y with rfl | ⟨j, m, rfl⟩
    · rfl
    · rw [hv, hp] at h
      cases h
    · rw [hp, hv] at h
      cases h
    rw [hp, hp] at h
    obtain ⟨hn, he⟩ := pt.inj h
    rw [e.injective he, Nat.cast_injective (R := ℝ) hn]
  intro D hd
  rw [← isOpen_compl_iff] at hd ⊢
  intro hx r
  have hdis : v ∈ Dᶜ := fun hv' ↦ hx ⟨v, hv', hv⟩
  have hf := (ho _).mp hd hdis
  by_cases he : r ∈ range e
  · obtain ⟨i, rfl⟩ := he
    refine ((hf i).image (Nat.cast : ℕ → ℝ)).subset ?_
    intro a ha
    obtain ⟨x, hD, he⟩ : pt a (e i) ∈ f '' D := of_not_not ha
    rcases hc x with rfl | ⟨j, n, rfl⟩
    · exact (hdis hD).elim
    rw [hp] at he
    obtain ⟨ha', he'⟩ := pt.inj he
    obtain rfl := e.injective he'
    exact ⟨n, fun h ↦ h hD, ha'⟩
  refine (finite_empty (α := ℝ)).subset ?_
  intro a ha
  obtain ⟨x, hD, he'⟩ : pt a r ∈ f '' D := of_not_not ha
  rcases hc x with rfl | ⟨j, n, rfl⟩
  · exact (hdis hD).elim
  rw [hp] at he'
  exact (he ⟨j, (pt.inj he').2⟩).elim

private theorem embeds_countable : ∃ f : SequentialFan → RealCofiniteFan, IsEmbedding f := by
  let f : SequentialFan → RealCofiniteFan
    | none => RealCofiniteFan.vertex
    | some (i, n) => pt n i
  exact ⟨f, embeds SequentialFan.vertex SequentialFan.pt SequentialFan.eq_vertex_or_exists_pt
    (fun _ ↦ SequentialFan.isOpen_iff) ⟨Nat.cast, Nat.cast_injective⟩ f rfl (fun _ _ ↦ rfl)⟩

/-- The sequential fan of size continuum embeds in the real cofinite fan. -/
theorem exists_embedding_continuumSequentialFan :
    ∃ f : CoreProductTransfers.ContinuumSequentialFan → RealCofiniteFan, IsEmbedding f := by
  obtain ⟨e⟩ : #(ℕ → ℕ) ≤ #ℝ := by
    rw [mk_arrow, lift_id, mk_nat, aleph0_power_aleph0, mk_real]
  let f : CoreProductTransfers.ContinuumSequentialFan → RealCofiniteFan
    | none => RealCofiniteFan.vertex
    | some (i, n) => pt n (e i)
  refine ⟨f, embeds CoreProductTransfers.ContinuumSequentialFan.vertex
    CoreProductTransfers.ContinuumSequentialFan.pt ?_
    (fun _ ↦ CoreProductTransfers.ContinuumSequentialFan.isOpen_iff) e f rfl (fun _ _ ↦ rfl)⟩
  rintro (_ | ⟨i, n⟩)
  · exact Or.inl rfl
  exact Or.inr ⟨i, n, rfl⟩

theorem tightness_power : boundingStar ≤ tightness (ℕ → RealCofiniteFan) := by
  obtain ⟨_, he⟩ := embeds_countable
  obtain ⟨_, hf⟩ := exists_embedding_continuumSequentialFan
  let g (p : RealCofiniteFan × RealCofiniteFan) (n : ℕ) := if n = 0 then p.1 else p.2
  have hg : IsEmbedding g := by
    apply Function.LeftInverse.isEmbedding (f := fun x ↦ (x 0, x 1))
      (fun ⟨_, _⟩ ↦ by simp [g]) ((continuous_apply 0).prodMk (continuous_apply 1))
    apply continuous_pi
    intro n
    by_cases h : n = 0
    · simpa [g, h] using continuous_fst
    simpa [g, h] using continuous_snd
  exact tightness_eq.ge.trans (tightness_le_of_isEmbedding (hg.comp (he.prodMap hf)))

assert_standard_axioms tightness_power

end FanProduct

end TopologyByExample.Cardinals.Standard

end
end _Consolidated_007

-- Source: TopologyByExample.Cardinals.StandardFanReduction
section _Consolidated_008

/-!
# Tightness of powers of the real cofinite fan

Replacing each point by a nonempty set of representatives in a sequential
fan allows closure witnesses to be transferred in arbitrary powers. At the
vertex we use the continuum many natural numbers in a distance code. A set
of these codes admitting a pointwise bound is finite.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

open Set Cardinal Topology

namespace TopologyByExample.Cardinals.Standard

namespace FanProduct

open CorePowerTransfers NaturalsContinuumPower

variable {X Y : Type} [TopologicalSpace X] [TopologicalSpace Y]

private def ModelsAt (x : X) (y : Y) (R : X → Y → Prop) : Prop :=
  (∀ u, ∃ v, R u v) ∧
  (∀ V, IsOpen V → y ∈ V → IsOpen {u | ∃ v ∈ V, R u v} ∧ ∃ v ∈ V, R x v) ∧
  (∀ U, IsOpen U → x ∈ U → ∃ V, IsOpen V ∧ y ∈ V ∧
    ∀ u v, R u v → v ∈ V → u ∈ U)

private theorem models_power (I : Type) (h : ∀ x : X, ∃ y : Y, ∃ R, ModelsAt x y R) :
    tightness (I → X) ≤ tightness (I → Y) := by
  classical
  choose b R hr using h
  let κ := tightness (I → Y)
  have hk : ℵ₀ ≤ κ := aleph0_le_tightness _
  rw [tightness_le_iff hk]
  intro A x hx
  let B := {z : I → Y | ∃ u ∈ A, ∀ i, R (x i) (u i) (z i)}
  have hb : (fun i ↦ b (x i)) ∈ closure B := by
    rw [mem_closure_iff]
    intro W hw hy
    obtain ⟨F, V, hv, hs⟩ := isOpen_pi_iff.mp hw _ hy
    let U (i : I) := {u | ∃ v ∈ V i, R (x i) u v}
    have hu (i : I) (hi : i ∈ F) : IsOpen (U i) ∧ x i ∈ U i :=
      (hr (x i)).2.1 (V i) (hv i hi).1 (hv i hi).2
    obtain ⟨u, hU, hA⟩ := mem_closure_iff.mp hx _ (isOpen_set_pi
      (s := U) F.finite_toSet (fun i hi ↦ (hu i hi).1)) (fun i hi ↦ (hu i hi).2)
    have he (i : I) : ∃ v, R (x i) (u i) v ∧ (i ∈ F → v ∈ V i) := by
      by_cases hi : i ∈ F
      · obtain ⟨v, hV, hR⟩ := hU i hi
        exact ⟨v, hR, fun _ ↦ hV⟩
      obtain ⟨v, hR⟩ := (hr (x i)).1 (u i)
      exact ⟨v, hR, fun h ↦ (hi h).elim⟩
    choose z hz hz' using he
    exact ⟨z, hs hz', u, hA, hz⟩
  obtain ⟨D, hd, hd', hy⟩ := (tightness_le_iff hk).mp le_rfl _ _ hb
  have he (z : D) : ∃ u ∈ A, ∀ i, R (x i) (u i) (z.val i) := hd z.property
  choose f hf hR using he
  refine ⟨range f, range_subset_iff.mpr hf, mk_range_le.trans hd', ?_⟩
  rw [mem_closure_iff]
  intro W hw hx'
  obtain ⟨F, U, hu, hs⟩ := isOpen_pi_iff.mp hw _ hx'
  have he (i : I) : ∃ V, IsOpen V ∧ b (x i) ∈ V ∧
      (i ∈ F → ∀ u v, R (x i) u v → v ∈ V → u ∈ U i) := by
    by_cases hi : i ∈ F
    · obtain ⟨V, ho, hv, ht⟩ := (hr (x i)).2.2 (U i) (hu i hi).1 (hu i hi).2
      exact ⟨V, ho, hv, fun _ ↦ ht⟩
    exact ⟨univ, isOpen_univ, mem_univ _, fun h ↦ (hi h).elim⟩
  choose V ho hv ht using he
  obtain ⟨z, hV, hz⟩ := mem_closure_iff.mp hy _
    (isOpen_set_pi (s := V) F.finite_toSet (fun i _ ↦ ho i)) (fun i _ ↦ hv i)
  exact ⟨_, hs (fun i hi ↦ ht i hi _ _ (hR ⟨z, hz⟩ i) (hV i hi)),
    mem_range_self (⟨z, hz⟩ : D)⟩

private theorem isolated_models (s : Spokes Y ℕ) {x : X} (h : IsOpen ({x} : Set X)) :
    ∃ y : Y, ∃ R, ModelsAt x y R := by
  let R := fun u v ↦ v = s.vertex ∨ u = x ∧ v = s.pt 0 0
  refine ⟨s.pt 0 0, R, fun u ↦ ⟨_, Or.inl rfl⟩, ?_, ?_⟩
  · intro V _ hv
    refine ⟨?_, _, hv, Or.inr ⟨rfl, rfl⟩⟩
    by_cases he : s.vertex ∈ V
    · have ht : {u | ∃ v ∈ V, R u v} = Set.univ :=
        eq_univ_of_forall (fun u ↦ ⟨_, he, Or.inl rfl⟩)
      rw [ht]
      exact isOpen_univ
    have ht : {u | ∃ v ∈ V, R u v} = {x} := by
      ext u
      constructor
      · rintro ⟨v, hV, hv' | ⟨rfl, _⟩⟩
        · exact (he (hv' ▸ hV)).elim
        exact mem_singleton _
      intro hu
      exact ⟨_, hv, Or.inr ⟨hu, rfl⟩⟩
    rwa [ht]
  intro U _ hx
  refine ⟨_, s.isolated 0 0, mem_singleton _, ?_⟩
  rintro u v (rfl | ⟨rfl, _⟩) h'
  · exact (s.ne 0 0 (mem_singleton_iff.mp h').symm).elim
  exact hx

private theorem vertex_models (t : Spokes X ℝ) (s : Spokes Y ℕ) :
    ∃ R, ModelsAt t.vertex s.vertex R := by
  obtain ⟨e⟩ : #ℝ ≤ #unitInterval := mk_real.le.trans_eq mk_unitInterval.symm
  obtain ⟨l⟩ : #(ℝ × unitInterval) ≤ #ℝ := by
    rw [mk_prod, lift_id, lift_id, mk_real, mk_unitInterval, mul_eq_self aleph0_le_continuum]
  let z (r a : ℝ) (i : unitInterval) := s.pt (l (r, i)) (distanceCode (e a) i)
  let R := fun u v ↦ (u = t.vertex ∧ v = s.vertex) ∨
    ∃ r a i, u = t.pt r a ∧ v = z r a i
  refine ⟨R, ?_, ?_, ?_⟩
  · intro u
    rcases t.cases u with rfl | ⟨r, a, rfl⟩
    · exact ⟨_, Or.inl ⟨rfl, rfl⟩⟩
    exact ⟨_, Or.inr ⟨r, a, 0, rfl, rfl⟩⟩
  · intro V ho hv
    refine ⟨t.isOpen_iff.mpr ?_, _, hv, Or.inl ⟨rfl, rfl⟩⟩
    intro _ r
    choose g hg using fun i ↦ (s.isOpen_iff.mp ho hv (l (r, i))).bddAbove
    apply (finite_distance_codes e g).subset
    intro a ha i
    apply hg i
    exact fun h ↦ ha ⟨_, h, Or.inr ⟨r, a, i, rfl, rfl⟩⟩
  intro U ho hu
  let V := {v | ∀ u, R u v → u ∈ U}
  refine ⟨V, s.isOpen_iff.mpr ?_, ?_, fun u v hR hv ↦ hv _ hR⟩
  · intro _ j
    by_cases hj : j ∈ range l
    · obtain ⟨⟨r, i⟩, rfl⟩ := hj
      apply ((t.isOpen_iff.mp ho hu r).image (fun a ↦ distanceCode (e a) i)).subset
      intro n hn
      by_contra he
      apply hn
      rintro u (⟨_, h⟩ | ⟨r', a, i', rfl, h⟩)
      · exact (s.ne _ _ h).elim
      obtain ⟨hl, hn'⟩ := s.inj h
      obtain ⟨rfl, rfl⟩ := Prod.mk.inj (l.injective hl)
      exact of_not_not fun h ↦ he ⟨a, h, hn'.symm⟩
    apply (finite_empty (α := ℕ)).subset
    intro n hn
    exfalso
    apply hn
    rintro u (⟨_, h⟩ | ⟨r, a, i, _, h⟩)
    · exact (s.ne _ _ h).elim
    exact (hj ⟨_, (s.inj h).1.symm⟩).elim
  rintro u (⟨rfl, _⟩ | ⟨r, a, i, _, h⟩)
  · exact hu
  exact (s.ne _ _ h.symm).elim

/-- Products of the real cofinite fan have the same tightness as products of
the ordinary sequential fan on continuum many spokes. -/
theorem tightness_power_eq (I : Type) : tightness (I → RealCofiniteFan) =
    tightness (I → CoreProductTransfers.ContinuumSequentialFan) := by
  apply le_antisymm
  · apply models_power
    intro x
    rcases LargeFans.cofinite.cases x with rfl | ⟨r, a, rfl⟩
    · exact ⟨_, vertex_models LargeFans.cofinite LargeFans.seq⟩
    exact isolated_models LargeFans.seq (LargeFans.cofinite.isolated r a)
  obtain ⟨_, he⟩ := exists_embedding_continuumSequentialFan
  exact tightness_le_of_isEmbedding (IsEmbedding.piMap fun _ : I ↦ he)

assert_standard_axioms tightness_power_eq

end FanProduct

/-- The tightness of a countable power is the supremum over its finite powers.
Each basic neighbourhood tests only finitely many coordinates. -/
theorem tightness_nat_power_eq_iSup (X : Type) [TopologicalSpace X] [Nonempty X] :
    tightness (ℕ → X) = ⨆ n : ℕ, tightness (Fin n → X) := by
  classical
  let κ := ⨆ n : ℕ, tightness (Fin n → X)
  have hk (n : ℕ) : tightness (Fin n → X) ≤ κ := le_ciSup bddAbove_of_small n
  have hi := (aleph0_le_tightness _).trans (hk 0)
  let p (n : ℕ) (z : ℕ → X) (i : Fin n) := z i
  have hp (n : ℕ) : Continuous (p n) := continuous_pi fun i ↦ continuous_apply i.val
  apply le_antisymm
  · rw [tightness_le_iff hi]
    intro A x hx
    have he (n : ℕ) : ∃ B ⊆ A, #B ≤ κ ∧ p n x ∈ closure (p n '' B) := by
      have hcl := image_closure_subset_closure_image (hp n) (mem_image_of_mem (p n) hx)
      obtain ⟨D, hd, hb, hc⟩ := (tightness_le_iff hi).mp (hk n) _ _ hcl
      choose f hf hf' using fun d : D ↦ show ∃ u ∈ A, p n u = d.val from hd d.property
      refine ⟨range f, range_subset_iff.mpr hf, mk_range_le.trans hb, closure_mono ?_ hc⟩
      exact fun d h ↦ ⟨_, mem_range_self (⟨d, h⟩ : D), hf' ⟨d, h⟩⟩
    choose B hb hb' hc using he
    refine ⟨⋃ n, B n, iUnion_subset hb, (mk_iUnion_le _).trans
      ((mul_le_mul' (mk_nat.trans_le hi) (ciSup_le' hb')).trans_eq (mul_eq_self hi)), ?_⟩
    rw [mem_closure_iff]
    intro W hw hx'
    obtain ⟨F, U, hu, hs⟩ := isOpen_pi_iff.mp hw x hx'
    let n := F.sup id + 1
    let S := {i : Fin n | i.val ∈ F}
    have ho := isOpen_set_pi (s := fun i : Fin n ↦ U i)
      (S.toFinite) (fun i hi ↦ (hu _ hi).1)
    obtain ⟨_, hV, y, hy, rfl⟩ := mem_closure_iff.mp (hc n) _ ho (fun _ h ↦ (hu _ h).2)
    refine ⟨y, hs (fun i h ↦ ?_), mem_iUnion.mpr ⟨n, hy⟩⟩
    exact hV ⟨i, Nat.lt_succ_of_le (Finset.le_sup (f := id) h)⟩ h
  apply ciSup_le'
  intro n
  obtain ⟨x⟩ := (inferInstance : Nonempty X)
  let e (z : Fin n → X) (i : ℕ) := if h : i < n then z ⟨i, h⟩ else x
  have he : IsEmbedding e := by
    apply Function.LeftInverse.isEmbedding (f := p n)
      (fun z ↦ funext fun i ↦ by simp [p, e, i.isLt]) (hp n)
    apply continuous_pi
    intro i
    by_cases h : i < n
    · simpa [e, h] using (continuous_apply (⟨i, h⟩ : Fin n) :
        Continuous fun z : Fin n → X ↦ z ⟨i, h⟩)
    simp only [e, dite_eq_right h]
    exact continuous_const
  exact tightness_le_of_isEmbedding he

assert_standard_axioms tightness_nat_power_eq_iSup

end TopologyByExample.Cardinals.Standard

end
end _Consolidated_008
