/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Cardinals.StandardCofinality
public import TopologyByExample.Cardinals.StandardDominatingOne
public import TopologyByExample.Cardinals.StandardStoneUniform
public import TopologyByExample.Cardinals.TinyBundle007
public import TopologyByExample.Cardinals.TinyBundle008
public import TopologyByExample.Spaces.LiphamLocallyConnectedWitnesses
public import TopologyByExample.Spaces.UltrafilterDiscreteExtension
import TopologyByExample.Crosswalk.AssertDecl

/-!
# `TopologyByExample.Cardinals.TinyBundle009`

Antichain bundle of 3 small modules to reduce per-file Lean startup overhead.

This file was consolidated by Antigravity (Google's AI model) working under the
direction of David R. MacIver, who reviews it and is responsible for it.
-/

-- Source: TopologyByExample.Cardinals.StandardStoneDoubledBases
section _Consolidated_001

/-!
# `TopologyByExample.Cardinals.StandardStoneDoubledBases`

Sparse DAG bundle of 2 module(s) preserving tree sparsity for parallel builds.

This file was consolidated by Antigravity (Google's AI model) working under the
direction of David R. MacIver, who reviews it and is responsible for it.
-/

-- Source: TopologyByExample.Cardinals.StandardStoneDoubled
section _Consolidated_001

/-!
# Two Cantor copies attached to an ultrafilter

For every duplicate choose a basic neighbourhood missing its corresponding
base point. Any one basic neighbourhood works for only countably many
duplicates. Combining the basic neighbourhood with a Cantor basic open
therefore gives an injection from the Cantor set.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

universe u

open Set Cardinal Topology

namespace TopologyByExample.Cardinals.Standard

namespace Doubled

open Filter TopologicalSpace

/-- The Cantor set used by the two layers. -/
abbrev C := ℕ → Bool

theorem mk_c : #C = 𝔠 := by
  rw [show C = (ℕ → Bool) from rfl, mk_arrow, lift_id, lift_id, mk_bool, mk_nat, two_power_aleph0]

theorem c_basis : ∃ B : Set (Set C), IsTopologicalBasis B ∧ #B ≤ ℵ₀ :=
  (weight_le_iff le_rfl).mp (weight_eq_aleph0_iff.mpr inferInstance).le

/-- A local base in which the open members are indexed by a small set. -/
def HasBase (X : Type) [TopologicalSpace X] (x : X) (κ : Cardinal.{0}) : Prop :=
  ∃ B : Set (Set X), (∀ b ∈ B, IsOpen b ∧ x ∈ b) ∧
    (∀ U, IsOpen U → x ∈ U → ∃ b ∈ B, b ⊆ U) ∧ #B ≤ κ

/-- The local data of the two doubled Cantor examples. -/
structure Diagram (X I : Type) [TopologicalSpace X] (p : Ultrafilter I) where
  /-- The ultrafilter copy. -/
  d : I → X
  /-- The base Cantor copy. -/
  b : C → X
  /-- The duplicate Cantor copy. -/
  t : C → X
  /-- Other points form a countable set with countable local bases. -/
  R : Set X
  small : R.Countable
  extra : ∀ x ∈ R, HasBase X x ℵ₀
  cover : ∀ x, x ∈ R ∨ x ∈ range d ∨ x ∈ range b ∨ x ∈ range t
  hi : Function.Injective d
  bi : Function.Injective b
  ti : Function.Injective t
  ne : ∀ z, b z ≠ t z
  open_d : ∀ A ∈ p, IsOpen (d '' A)
  mem_d : ∀ U : Set X, IsOpen U → (∃ i, d i ∈ U) → d ⁻¹' U ∈ p
  open_b : IsOpenMap b
  cont_b : Continuous b
  mem_t : ∀ U : Set X, IsOpen U → ∀ z, t z ∈ U →
    ∃ V : Set C, IsOpen V ∧ z ∈ V ∧ t '' V ⊆ U ∧ b '' (V \ {z}) ⊆ U ∧ d ⁻¹' U ∈ p
  open_t : ∀ A ∈ p, ∀ V : Set C, IsOpen V → ∀ z,
    IsOpen (d '' A ∪ t '' V ∪ b '' (V \ {z}))

variable {X I : Type} [TopologicalSpace X] {p : Ultrafilter I}

namespace Diagram

variable (s : Diagram X I p)

include s in
theorem size (hi : #I ≤ 𝔠) : #X = 𝔠 := by
  refine le_antisymm ?_ (mk_c.ge.trans (mk_le_of_injective s.bi))
  have hs : Set.univ ⊆ s.R ∪ (range s.d ∪ (range s.b ∪ range s.t)) := fun x _ ↦ s.cover x
  have hu (A B : Set X) (ha : #A ≤ 𝔠) (hb : #B ≤ 𝔠) : #↥(A ∪ B) ≤ 𝔠 :=
    (mk_union_le _ _).trans ((add_le_add ha hb).trans_eq (add_eq_self aleph0_le_continuum))
  rw [← mk_univ]
  exact (mk_le_mk_of_subset hs).trans (hu _ _
    ((le_aleph0_iff_set_countable.mpr s.small).trans aleph0_le_continuum)
    (hu _ _ (mk_range_le.trans hi) (hu _ _ (mk_range_le.trans_eq mk_c)
      (mk_range_le.trans_eq mk_c))))

include s in
theorem continuum_le_weight [T1Space X] : 𝔠 ≤ weight X := by
  obtain ⟨B, hb, hc⟩ := c_basis
  obtain ⟨W, hw, hs⟩ := exists_basis_mk_le_weight X
  have he (z : C) : ∃ w : W, ∃ v : B, z ∈ v.val ∧ s.b z ∉ w.val ∧
      s.b '' (v.val \ {z}) ⊆ w.val := by
    obtain ⟨w, hm, hz, hsub⟩ := hw.exists_subset_of_mem_open
      (show s.t z ∈ ({s.b z}ᶜ : Set X) from (s.ne z).symm) isClosed_singleton.isOpen_compl
    obtain ⟨V, hv, hx, -, hp, -⟩ := s.mem_t _ (hw.isOpen hm) z hz
    obtain ⟨v, hbv, hxv, hV⟩ := hb.exists_subset_of_mem_open hx hv
    exact ⟨⟨w, hm⟩, ⟨v, hbv⟩, hxv, fun h ↦ hsub h rfl,
      (image_mono (sdiff_subset_sdiff hV Subset.rfl)).trans hp⟩
  choose w v hz hn hsub using he
  have hf : Function.Injective (fun z ↦ (w z, v z)) := by
    intro y z h
    have hw : w y = w z := congrArg Prod.fst h
    have hv : v y = v z := congrArg Prod.snd h
    by_contra hne
    exact hn y (hw.symm ▸ hsub z (mem_image_of_mem _ ⟨hv ▸ hz y, hne⟩))
  refine mk_c.ge.trans ((mk_le_of_injective hf).trans ?_)
  rw [mk_prod, lift_id, lift_id]
  have hk := aleph0_le_weight X
  exact (mul_le_mul' hs (hc.trans hk)).trans_eq (mul_eq_self hk)

include s in
theorem piCharacter [Nonempty I] (hp : (p : Filter I) ≤ cofinite) :
    ultraCharacter p ≤ Cardinals.piCharacter X := by
  apply ultraCharacter_le_piCharacter_of_trace hp s.hi s.open_d
  intro V ho hn hsub
  obtain ⟨x, hx⟩ := hn
  obtain ⟨i, rfl⟩ := hsub hx
  exact s.mem_d _ ho ⟨i, hx⟩

include s in
theorem networkWeight (hi : ℵ₀ ≤ #I) : Cardinals.networkWeight X ≤ #I := by
  obtain ⟨B, hb, hc⟩ := c_basis
  let N := (fun x ↦ ({x} : Set X)) '' (s.R ∪ range s.d) ∪
    (Set.image s.b '' B ∪ Set.image s.t '' B)
  rw [networkWeight_le_iff hi]
  refine ⟨N, ?_, ?_⟩
  · intro x U ho hx
    rcases s.cover x with h | h | ⟨z, rfl⟩ | ⟨z, rfl⟩
    · exact ⟨_, Or.inl (mem_image_of_mem _ (Or.inl h)), mem_singleton x,
        singleton_subset_iff.mpr hx⟩
    · exact ⟨_, Or.inl (mem_image_of_mem _ (Or.inr h)), mem_singleton x,
        singleton_subset_iff.mpr hx⟩
    · obtain ⟨v, hm, hz, hv⟩ := hb.exists_subset_of_mem_open
        (show z ∈ s.b ⁻¹' U from hx) (ho.preimage s.cont_b)
      exact ⟨_, Or.inr (Or.inl (mem_image_of_mem _ hm)), mem_image_of_mem _ hz,
        image_subset_iff.mpr hv⟩
    obtain ⟨V, hv, hz, hs, -, -⟩ := s.mem_t _ ho z hx
    obtain ⟨v, hm, hz, hv⟩ := hb.exists_subset_of_mem_open hz hv
    exact ⟨_, Or.inr (Or.inr (mem_image_of_mem _ hm)), mem_image_of_mem _ hz,
      (image_mono hv).trans hs⟩
  have hu (A B : Set (Set X)) (ha : #A ≤ #I) (hb : #B ≤ #I) : #↥(A ∪ B) ≤ #I :=
    (mk_union_le _ _).trans ((add_le_add ha hb).trans_eq (add_eq_self hi))
  refine hu _ _ (mk_image_le.trans ?_) (hu _ _ (mk_image_le.trans (hc.trans hi))
    (mk_image_le.trans (hc.trans hi)))
  exact (mk_union_le _ _).trans ((add_le_add
    ((le_aleph0_iff_set_countable.mpr s.small).trans hi) mk_range_le).trans_eq (add_eq_self hi))

end Diagram

end Doubled

end TopologyByExample.Cardinals.Standard

end
end _Consolidated_001

-- Source: TopologyByExample.Cardinals.StandardStoneDoubledBases
section _Consolidated_002

/-!
# Local bases in the doubled Cantor examples

At a duplicate combine an ultrafilter basis member with a Cantor basic
neighbourhood and its punctured copy. A decreasing countable family
of trace sets with empty intersection gives countable pseudocharacter.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

universe u

open Set Cardinal Topology

namespace TopologyByExample.Cardinals.Standard

namespace Doubled

open Filter TopologicalSpace

variable {X I : Type} [TopologicalSpace X] {p : Ultrafilter I}

private theorem isolates {J : Type} [Countable J] (x : X) (V : J → Set X)
    (ho : ∀ j, IsOpen (V j)) (hx : ∀ j, x ∈ V j)
    (hy : ∀ y, y ≠ x → ∃ j, y ∉ V j) :
    ∃ U : Set (Set X), (∀ u ∈ U, IsOpen u) ∧ ⋂₀ U = {x} ∧ #U ≤ ℵ₀ := by
  refine ⟨range V, forall_mem_range.mpr ho, ?_, mk_range_le.trans mk_le_aleph0⟩
  rw [sInter_range]
  refine Subset.antisymm (fun y h ↦ ?_) (singleton_subset_iff.mpr (mem_iInter.mpr hx))
  by_contra hn
  obtain ⟨j, hj⟩ := hy y hn
  exact hj (mem_iInter.mp h j)

private def cyl (z : C) (k : ℕ) : Set C := {y | y k = z k}

private theorem cyl_open (z : C) (k : ℕ) : IsOpen (cyl z k) :=
  (isOpen_discrete ({z k} : Set Bool)).preimage (continuous_apply (A := fun _ : ℕ ↦ Bool) k)

omit [TopologicalSpace X] in
private theorem exists_miss {J : Type} {f : J → X} (hi : Function.Injective f)
    (y : X) (V : ℕ → Set J) (h : ∀ i, f i = y → ∃ n, i ∉ V n) :
    ∃ n, y ∉ f '' V n := by
  by_cases hm : y ∈ range f
  · obtain ⟨i, rfl⟩ := hm
    obtain ⟨n, hn⟩ := h i rfl
    exact ⟨n, fun h' ↦ hn (hi.mem_set_image.mp h')⟩
  exact ⟨0, fun h ↦ hm (image_subset_range _ _ h)⟩

namespace Diagram

variable (s : Diagram X I p)

include s in
theorem character (hp : ℵ₀ ≤ ultraCharacter p) : Cardinals.character X ≤ ultraCharacter p := by
  obtain ⟨B, hb, hc⟩ := c_basis
  rw [character_le_iff hp]
  intro x
  rcases s.cover x with hr | ⟨i, rfl⟩ | ⟨z, rfl⟩ | ⟨z, rfl⟩
  · obtain ⟨B, ho, hs, hc⟩ := s.extra x hr
    exact ⟨B, ho, hs, hc.trans hp⟩
  · refine local_base_of_trace (p := p) (ι := s.d) le_rfl
      (fun _ ho hx ↦ s.mem_d _ ho ⟨i, hx⟩) ?_
    intro A hA
    rw [← image_insert_eq]
    exact s.open_d _ (mem_of_superset hA (subset_insert _ _))
  · obtain ⟨N, ho, hs, hn⟩ := (character_le_iff (X := C) le_rfl).mp
      (character_eq_aleph0_iff.mpr inferInstance).le z
    refine ⟨Set.image s.b '' N, ?_, ?_, mk_image_le.trans (hn.trans hp)⟩
    · rintro _ ⟨V, hv, rfl⟩
      exact ⟨s.open_b _ (ho _ hv).1, mem_image_of_mem _ (ho _ hv).2⟩
    intro U hU hx
    obtain ⟨V, hv, hsub⟩ := hs _ (hU.preimage s.cont_b) hx
    exact ⟨_, mem_image_of_mem _ hv, image_subset_iff.mpr hsub⟩
  obtain ⟨F, hm, hs, hf⟩ := (ultraCharacter_le_iff p).mp le_rfl
  let W := fun a : F × {b : B // z ∈ b.val} ↦
    s.d '' a.1.val ∪ s.t '' a.2.val.val ∪ s.b '' (a.2.val.val \ {z})
  refine ⟨range W, ?_, ?_, mk_range_le.trans ?_⟩
  · rintro _ ⟨a, rfl⟩
    exact ⟨s.open_t _ (hm _ a.1.property) _ (hb.isOpen a.2.val.property) z,
      Or.inl (Or.inr (mem_image_of_mem _ a.2.property))⟩
  · intro U hU hx
    obtain ⟨V, ho, hz, ht, hsub, hp⟩ := s.mem_t _ hU z hx
    obtain ⟨v, hv, hvz, hvV⟩ := hb.exists_subset_of_mem_open hz ho
    obtain ⟨b, hF, hbd⟩ := hs _ hp
    exact ⟨_, mem_range_self ((⟨b, hF⟩ : F), ⟨⟨v, hv⟩, hvz⟩),
      union_subset (union_subset (image_subset_iff.mpr hbd) ((image_mono hvV).trans ht))
        ((image_mono (sdiff_subset_sdiff hvV Subset.rfl)).trans hsub)⟩
  rw [mk_prod, lift_id, lift_id]
  exact (mul_le_mul' hf ((mk_subtype_le _).trans (hc.trans hp))).trans_eq (mul_eq_self hp)

include s in
theorem pseudocharacter [T1Space X] (A : ℕ → Set I) (ha : ∀ n, A n ∈ p)
    (hn : ∀ i, ∃ n, i ∉ A n) : Cardinals.pseudocharacter X ≤ ℵ₀ := by
  rw [pseudocharacter_le_iff le_rfl]
  intro x
  rcases s.cover x with hr | ⟨i, rfl⟩ | ⟨z, rfl⟩ | ⟨z, rfl⟩
  · obtain ⟨B, ho, hs, hc⟩ := s.extra x hr
    have : Countable B := mk_le_aleph0_iff.mp hc
    refine isolates x (fun b : B ↦ b.val) (fun b ↦ (ho _ b.property).1)
      (fun b ↦ (ho _ b.property).2) ?_
    intro y h
    obtain ⟨b, hb, hsub⟩ := hs _ (isClosed_singleton (x := y)).isOpen_compl h.symm
    exact ⟨⟨b, hb⟩, fun hi ↦ hsub hi rfl⟩
  · refine isolates (s.d i) (fun n ↦ s.d '' insert i (A n))
      (fun n ↦ s.open_d _ (mem_of_superset (ha n) (subset_insert _ _)))
      (fun _ ↦ mem_image_of_mem _ (mem_insert _ _)) ?_
    intro y hy
    refine exists_miss s.hi y _ fun j hj ↦ ?_
    obtain ⟨k, hk⟩ := hn j
    exact ⟨k, fun h ↦ hy (hj.symm.trans (congrArg s.d (h.resolve_right hk)))⟩
  · refine isolates (s.b z) (fun n ↦ s.b '' cyl z n)
      (fun n ↦ s.open_b _ (cyl_open _ _)) (fun _ ↦ mem_image_of_mem _ rfl) ?_
    intro y hy
    exact exists_miss s.bi y _ fun j hj ↦ Function.ne_iff.mp
      (fun h ↦ hy (hj.symm.trans (congrArg s.b h)))
  let W := fun a : ℕ × ℕ ↦ cyl z a.1 ∩ cyl z a.2
  refine isolates (s.t z) (fun a : ℕ × (ℕ × ℕ) ↦
    s.d '' A a.1 ∪ s.t '' W a.2 ∪ s.b '' (W a.2 \ {z}))
    (fun a ↦ s.open_t _ (ha _) _ ((cyl_open _ _).inter (cyl_open _ _)) z)
    (fun _ ↦ Or.inl (Or.inr (mem_image_of_mem _ ⟨rfl, rfl⟩))) ?_
  intro y hy
  obtain ⟨n, hd⟩ := exists_miss s.hi y A (fun i _ ↦ hn i)
  obtain ⟨k, ht⟩ := exists_miss s.ti y (cyl z) (fun j hj ↦ Function.ne_iff.mp
    (fun h ↦ hy (hj.symm.trans (congrArg s.t h))))
  have hb : ∃ k, y ∉ s.b '' (cyl z k \ {z}) := by
    refine exists_miss s.bi y _ (fun j _ ↦ ?_)
    by_cases h : j = z
    · exact ⟨0, fun hj ↦ hj.2 h⟩
    obtain ⟨m, hm⟩ := Function.ne_iff.mp h
    exact ⟨m, fun hj ↦ hm hj.1⟩
  obtain ⟨m, hm⟩ := hb
  refine ⟨(n, k, m), ?_⟩
  rintro ((h | h) | h)
  · exact hd h
  · exact ht (image_mono inter_subset_left h)
  exact hm (image_mono (sdiff_subset_sdiff inter_subset_right Subset.rfl) h)

assert_standard_axioms character
assert_standard_axioms pseudocharacter

end Diagram

end Doubled

end TopologyByExample.Cardinals.Standard

end
end _Consolidated_002

end _Consolidated_001

-- Source: TopologyByExample.Cardinals.StandardStoneLayer
section _Consolidated_002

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
end

end _Consolidated_002

-- Source: TopologyByExample.Cardinals.StandardStoneDiscrete
section _Consolidated_003

/-!
# Discrete extensions of an ultrafilter topology

The new points are closed discrete. At each point closure is tested
by a countable open neighbourhood, and tails in the ultrafilter copy
suffice to isolate that point.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

universe u

open Set Cardinal Topology

namespace TopologyByExample.Cardinals.Standard

open Filter

/-- A countable neighbourhood of a point suffices for testing closure there. -/
theorem tightness_le_of_countable_neighbourhoods {X : Type} [TopologicalSpace X]
    (h : ∀ x : X, ∃ U : Set X, IsOpen U ∧ x ∈ U ∧ U.Countable) :
    tightness X ≤ ℵ₀ := by
  rw [tightness_le_iff le_rfl]
  intro A x hx
  obtain ⟨V, ho, hxV, hc⟩ := h x
  refine ⟨V ∩ A, inter_subset_right, le_aleph0_iff_set_countable.mpr
    (hc.mono inter_subset_left), mem_closure_iff.mpr ?_⟩
  intro U hU hxU
  obtain ⟨y, ⟨hyU, hyV⟩, hy⟩ := mem_closure_iff.mp hx _ (hU.inter ho) ⟨hxU, hxV⟩
  exact ⟨y, hyU, hyV, hy⟩

/-- A countable neighbourhood at each point gives countable pseudocharacter
in a T₁ space. -/
theorem pseudocharacter_le_of_countable_neighbourhoods {X : Type} [TopologicalSpace X]
    [T1Space X] (h : ∀ x : X, ∃ U : Set X, IsOpen U ∧ x ∈ U ∧ U.Countable) :
    pseudocharacter X ≤ ℵ₀ := by
  rw [pseudocharacter_le_iff le_rfl]
  intro x
  obtain ⟨V, ho, hx, hc⟩ := h x
  let W := fun y : X ↦ ({y}ᶜ : Set X)
  refine ⟨insert V (W '' (V \ {x})), ?_, ?_, le_aleph0_iff_set_countable.mpr
    (((hc.mono sdiff_subset).image W).insert _)⟩
  · rintro _ (rfl | ⟨y, -, rfl⟩)
    · exact ho
    exact isClosed_singleton.isOpen_compl
  refine Subset.antisymm (fun y hy ↦ ?_) (singleton_subset_iff.mpr (mem_sInter.mpr ?_))
  · by_contra hn
    have h : y ∈ V \ {x} := ⟨mem_sInter.mp hy _ (mem_insert _ _), hn⟩
    exact mem_sInter.mp hy (W y) (mem_insert_of_mem _ (mem_image_of_mem _ h)) rfl
  rintro _ (rfl | ⟨y, hy, rfl⟩)
  · exact hx
  exact fun he ↦ hy.2 (mem_singleton_iff.mp he).symm

open UltrafilterDiscreteExtension

private theorem hi : Function.Injective nat := fun _ _ h ↦ nat.inj h

private theorem ho (x : UltrafilterDiscreteExtension) (A : Set ℕ) (hA : A ∈ hyperfilter ℕ) :
    IsOpen (insert x (nat '' A)) :=
  Or.inr (mem_of_superset hA fun _ hn ↦ mem_insert_of_mem _ (mem_image_of_mem _ hn))

private theorem neighbourhoods (x : UltrafilterDiscreteExtension) :
    ∃ U : Set UltrafilterDiscreteExtension, IsOpen U ∧ x ∈ U ∧ U.Countable :=
  ⟨_, ho x Set.univ univ_mem, mem_insert _ _, ((countable_univ.image nat).insert x)⟩

theorem ultraDiscrete_size : #UltrafilterDiscreteExtension = ℵ₁ := by
  have hi : Function.Injective UltrafilterDiscreteExtension.ord :=
    fun _ _ h ↦ UltrafilterDiscreteExtension.ord.inj h
  refine le_antisymm ?_ (mk_omegaOne.ge.trans (mk_le_of_injective hi))
  have hu : Set.univ ⊆ range nat ∪ range UltrafilterDiscreteExtension.ord := by
    rintro (n | a) _
    exacts [Or.inl (mem_range_self n), Or.inr (mem_range_self a)]
  rw [← mk_univ]
  exact (mk_le_mk_of_subset hu).trans ((mk_union_le _ _).trans
    ((add_le_add (mk_range_le.trans (mk_nat.trans_le aleph0_lt_aleph_one.le))
      (mk_range_le.trans_eq mk_omegaOne)).trans_eq (add_eq_self aleph0_lt_aleph_one.le)))

theorem ultraDiscrete_extent : ℵ₁ ≤ extent UltrafilterDiscreteExtension := by
  let g := UltrafilterDiscreteExtension.ord
  have hg : Function.Injective g := fun _ _ h ↦ UltrafilterDiscreteExtension.ord.inj h
  rw [← mk_omegaOne, ← mk_range_eq _ hg]
  apply mk_le_extent
  · apply isOpen_compl_iff.mp
    exact Or.inr (mem_of_superset univ_mem fun n _ ↦ by simp [g])
  refine isDiscrete_iff_forall_mem_exists_isOpen.mpr fun x hx ↦
    ⟨_, ho x Set.univ univ_mem, Subset.antisymm ?_
      (singleton_subset_iff.mpr ⟨mem_insert _ _, hx⟩)⟩
  rintro _ ⟨h, a, rfl⟩
  exact h.resolve_right (by simp [g])

theorem ultraDiscrete_piCharacter : hyperCharacter ≤ piCharacter UltrafilterDiscreteExtension := by
  apply ultraCharacter_le_piCharacter_of_trace hyperfilter_le_cofinite hi
  · exact fun _ ha ↦ Or.inr (mem_of_superset ha (subset_preimage_image _ _))
  exact fun _ ho hn _ ↦ (isOpen_iff.mp ho).resolve_left hn.ne_empty

theorem ultraDiscrete_character : character UltrafilterDiscreteExtension ≤ hyperCharacter := by
  rw [character_le_iff aleph0_le_hyperCharacter]
  exact fun x ↦ local_base_of_trace (p := hyperfilter ℕ) le_rfl
    (fun _ h hx ↦ (isOpen_iff.mp h).resolve_left (nonempty_of_mem hx).ne_empty) (ho x)

theorem ultraDiscrete_weight : weight UltrafilterDiscreteExtension ≤ 𝔠 :=
  (weight_le_max_card_character _).trans (max_le
    ((card_le_iff aleph0_le_continuum).mpr (ultraDiscrete_size.trans_le aleph_one_le_continuum))
    (ultraDiscrete_character.trans hyperCharacter_le_continuum))

theorem ultraDiscrete_pseudocharacter : pseudocharacter UltrafilterDiscreteExtension ≤ ℵ₀ :=
  pseudocharacter_le_of_countable_neighbourhoods neighbourhoods

theorem ultraDiscrete_tightness : tightness UltrafilterDiscreteExtension ≤ ℵ₀ :=
  tightness_le_of_countable_neighbourhoods neighbourhoods

assert_standard_axioms ultraDiscrete_piCharacter
assert_standard_axioms ultraDiscrete_extent

end TopologyByExample.Cardinals.Standard
end

end _Consolidated_003
