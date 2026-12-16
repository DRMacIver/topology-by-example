/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Cardinals.Basic
public import TopologyByExample.Cardinals.ForcingBaseTwin006
public import TopologyByExample.Cardinals.LargePowerLayerSpaceRank
public import TopologyByExample.Cardinals.LargePowerPlateauDense
public import TopologyByExample.Cardinals.LargePowerSingularFamily
public import TopologyByExample.Cardinals.LargePowerSingularMerge
public import TopologyByExample.Cardinals.SpacesGchCore
import TopologyByExample.Crosswalk.AssertDecl

/-!
# `TopologyByExample.Cardinals.LargePowerSingularRecipes`

Sparse DAG bundle of 13 module(s) preserving tree sparsity for parallel builds.

This file was consolidated by Antigravity (Google's AI model) working under the
direction of David R. MacIver, who reviews it and is responsible for it.
-/

-- Source: TopologyByExample.Cardinals.LargePowerSingularScheme
section _Consolidated_001

/-!
# Capturing large families using prefixes of selected branches

At height ω₁, all countably generated nodes together may be too numerous.
Use only nodes which are actual prefixes of selected branches. A large
family has a nonisolated member in the prefix topology, since an isolating
prefix for every member would code the family by the small levels.
Approximations to that member at countably many increasing levels give
a node of the required kind.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

open Cardinal Set Function

namespace TopologyByExample.Cardinals.SingularTests

open NodeTree (Node Near)

variable {μ : Cardinal.{0}}

local instance : Infinite I :=
  aleph0_le_mk_iff.mp ((aleph0_le_aleph _).trans_eq (mk_ord_toType _).symm)

private abbrev Code (f : Family μ) :=
  Σ i : I, range (fun b : f.B ↦ fun j : Iic i ↦ b.val j.val)

private theorem mk_code_le (f : Family μ) : #(Code f) ≤ aleph 1 := by
  rw [Code, mk_sigma]
  exact (sum_le_mk_mul_iSup _).trans ((mul_le_mul' (mk_ord_toType _).le
    (ciSup_le' f.prefixes)).trans_eq (mul_eq_self (aleph0_le_aleph _)))

private theorem nonisolated (f : Family μ) (E : Set f.B) (hE : aleph 1 < #E) :
    ∃ b : E, ∀ i : I, ∃ c ∈ E, (∀ j ≤ i, c.val j = b.val.val j) ∧
      ∃ k, c.val k ≠ b.val.val k := by
  by_contra! h
  choose t ht using h
  let g (b : E) : Code f := ⟨t b, _, mem_range_self b.val⟩
  have hi : Injective g := by
    intro a b he
    let bit (j : I) (z : Code f) := if h : j ≤ z.1 then z.2.val ⟨j, h⟩ else false
    have ht' : t a = t b := congrArg Sigma.fst he
    apply Subtype.ext
    apply Subtype.ext
    symm
    refine funext (ht a b.val b.property ?_)
    intro j hj
    have hj' : j ≤ t b := hj.trans_eq ht'
    simpa only [bit, g, hj, hj', ↓reduceDIte] using congrArg (bit j) he.symm
  exact hE.not_ge ((mk_le_of_injective hi).trans (mk_code_le _))

private theorem first_bound (s : ℕ → I) : ∃ i : I, ∀ j, j < i ↔ ∃ n, j ≤ s n := by
  let U := {i : I | ∀ n, s n < i}
  have hu : U.Nonempty := by
    have hc : Order.cof I = aleph 1 := by
      rw [Ordinal.cof_toType, Cardinal.isRegular_aleph_one.cof_ord]
    have hn : ¬ IsCofinal (range s) := by
      intro he
      have hw : (ℵ₀ : Cardinal.{0}) < aleph 1 := by simp
      exact hw.not_ge (hc.ge.trans ((Order.cof_le he).trans (mk_range_le.trans_eq mk_nat)))
    obtain ⟨i, hi⟩ := not_isCofinal_iff.mp hn
    exact ⟨i, fun n ↦ hi _ (mem_range_self n)⟩
  let i := WellFounded.min wellFounded_lt U hu
  have hi : i ∈ U := WellFounded.min_mem wellFounded_lt U hu
  refine ⟨i, fun j ↦ ⟨fun hj ↦ ?_, fun ⟨n, hn⟩ ↦ hn.trans_lt (hi n)⟩⟩
  by_contra! h
  exact WellFounded.not_lt_min wellFounded_lt U (show j ∈ U from h) hj

private def decode (f : Family μ) (z : Code f) : Set I × Branch :=
  (Iio z.1, fun j ↦ if h : j < z.1 then z.2.val ⟨j, h.le⟩ else false)

/-- Keep the countably generated prefixes of actual branches that other
selected branches approach arbitrarily closely. -/
def Family.anchors (f : Family μ) : Set (Node I) :=
  {s | (∃ b : f.B, ∀ i ∈ s.dom, b.val i = s.bits i) ∧
    ∀ i ∈ s.dom, ∃ b : f.B, Near s i b.val}

theorem mk_anchors_le (f : Family μ) : #f.anchors ≤ aleph 1 := by
  have hc (s : f.anchors) : (s.val.dom, s.val.bits) ∈ range (decode f) := by
    obtain ⟨i, hi⟩ := first_bound s.val.cut
    obtain ⟨b, hb⟩ := s.property.1
    have h (j : I) : j ∈ s.val.dom ↔ j < i := (s.val.mem_iff j).trans (hi j).symm
    let z : Code f := ⟨i, _, mem_range_self b⟩
    refine ⟨z, Prod.ext (Set.ext fun j ↦ (h j).symm) (funext fun j ↦ ?_)⟩
    by_cases hj : j < i
    · simpa [decode, z, hj] using hb j ((h j).mpr hj)
    · simp [decode, z, hj, s.val.pad j ((h j).not.mpr hj)]
  let code (s : f.anchors) : range (decode f) := ⟨_, hc s⟩
  have hi : Injective code := by
    intro s t he
    have h := congrArg Subtype.val he
    exact Subtype.ext (Node.ext (congrArg Prod.fst h) (congrArg Prod.snd h))
  exact (mk_le_of_injective hi).trans (mk_range_le.trans (mk_code_le _))

theorem capture (f : Family μ) (E : Set f.B) (hE : aleph 1 < #E) :
    ∃ s ∈ f.anchors, ∀ i ∈ s.dom, ∃ b ∈ E, Near s i b.val := by
  obtain ⟨b, hb⟩ := nonisolated f E hE
  choose c hc hag k hk using hb
  let s : ℕ → I := Nat.rec (Classical.arbitrary I) fun _ i ↦ k i
  obtain ⟨i, hi⟩ := first_bound s
  let z : Code f := ⟨i, _, mem_range_self b.val⟩
  let t : Node I := ⟨(decode f z).1, (decode f z).2, ⟨s, hi⟩, by
    intro j hj
    exact dite_eq_right hj⟩
  have he (j : I) (hj : j < i) : t.bits j = b.val.val j := by
    simp [t, decode, z, hj]
  have ht (j : I) (hj : j ∈ t.dom) : ∃ a ∈ E, Near t j a.val := by
    obtain ⟨n, hn⟩ := (hi j).mp hj
    have hs : k (s n) < i := (hi _).mpr ⟨n + 1, le_rfl⟩
    refine ⟨c (s n), hc _, fun l hl ↦ (hag _ _ (hl.trans hn)).trans
      (he l (hl.trans_lt hj)).symm, k (s n), hs, ?_⟩
    rw [he _ hs]
    exact hk _
  refine ⟨t, ⟨⟨b.val, fun j hj ↦ (he j hj).symm⟩, fun j hj ↦ ?_⟩, ht⟩
  obtain ⟨a, _, ha⟩ := ht j hj
  exact ⟨a, ha⟩

/-- At most ℵ₁ special nodes suffice to capture every set of more than ℵ₁ branches. -/
theorem exists_anchors (f : Family μ) :
    ∃ S : Set (Node I), #S ≤ aleph 1 ∧
      (∀ s ∈ S, ∀ i ∈ s.dom, ∃ b : f.B, Near s i b.val) ∧
      ∀ E : Set f.B, aleph 1 < #E → ∃ s ∈ S, ∀ i ∈ s.dom, ∃ b ∈ E, Near s i b.val :=
  ⟨f.anchors, mk_anchors_le f, fun _ h ↦ h.2, capture f⟩

/-- Supply the selected anchors to the general branch construction. -/
def input (h : aleph 1 ≤ μ) (f : Family μ) : Layers.Branches.Family (aleph 1) μ where
  I := I
  color := f.color
  B := f.B
  infinite := aleph0_le_aleph _
  le := h
  mk_I := (mk_ord_toType _).le
  mk_B := f.mk_B
  prefixes := f.prefixes
  rich := f.rich
  anchors := f.anchors
  mk_anchors := mk_anchors_le f
  approach := fun _ h ↦ h.2
  capture := capture f

/-- A family with small levels on ω₁ gives a system of layered tests. -/
def scheme (h : aleph 1 ≤ μ) (f : Family μ) : Layers.Scheme (aleph 1) μ :=
  Layers.Branches.scheme (input h f)

assert_standard_axioms scheme

end TopologyByExample.Cardinals.SingularTests

end
end _Consolidated_001

-- Source: TopologyByExample.Cardinals.LargePowerSingularPower
section _Consolidated_002

/-!
# Countable powers of layered spaces

Group disjoint basic cylinders by their finite supports, tags and
intensities. Each group has a common finite index set for all tests.
The merging property therefore bounds its cardinality, and there are
only countably many such groups.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Cardinals.Layers

open Cardinal Set Function TopologicalSpace

variable {κ μ : Cardinal.{0}} {s : Scheme κ μ}

private abbrev Box (s : Scheme κ μ) := Σ I : Finset ℕ, I → Point s × ℕ

private def cylinder (b : Box s) : Set (ℕ → Point s) :=
  ⋂ i : b.1, (fun y : ℕ → Point s ↦ y i.val) ⁻¹' ((b.2 i).1.basic (b.2 i).2)

private theorem cylinder_basis (s : Scheme κ μ) :
    IsTopologicalBasis (range (cylinder (s := s))) := by
  refine isTopologicalBasis_of_isOpen_of_nhds ?_ ?_
  · rintro _ ⟨b, rfl⟩
    refine isOpen_iInter_of_finite fun i ↦ ?_
    have hc : Continuous (fun y : ℕ → Point s ↦ y i.val) := continuous_apply i.val
    exact (Point.open_basic _ _).preimage hc
  intro x U hx ho
  obtain ⟨I, V, hv, hs⟩ := isOpen_pi_iff.mp ho x hx
  have hex (i : I) : ∃ n, (x i).basic n ⊆ V i :=
    Point.open_iff.mp (hv _ i.property).1 _ (hv _ i.property).2
  choose n hn using hex
  let b : Box s := ⟨I, fun i ↦ (x i, n i)⟩
  refine ⟨_, mem_range_self b, mem_iInter.mpr fun i ↦ Point.self_mem _ _, ?_⟩
  exact fun y hy ↦ hs fun i hi ↦ hn ⟨i, hi⟩ (mem_iInter.mp hy ⟨i, hi⟩)

private theorem weight_le (s : Scheme κ μ) : weight (ℕ → Point s) ≤ μ := by
  have hm := s.countable_le.trans s.le
  refine (weight_le_iff hm).mpr ⟨_, cylinder_basis s, mk_range_le.trans ?_⟩
  change #(Σ I : Finset ℕ, I → Point s × ℕ) ≤ μ
  rw [mk_sigma]
  refine (sum_le_mk_mul_iSup _).trans
    (Cardinal.mul_le_of_le hm (mk_le_aleph0.trans hm) (ciSup_le' fun I ↦ ?_))
  rw [mk_arrow, lift_id, lift_id, mk_prod, lift_id, lift_id, mk_nat, Point.mk_point,
    Cardinal.mul_aleph0_eq hm, mk_fintype]
  exact power_nat_le hm

private abbrev Shape := Σ I : Finset ℕ, I → List ℕ × ℕ

private def shape (b : Box s) : Shape := ⟨b.1, fun i ↦ ((b.2 i).1.tag, (b.2 i).2)⟩

private theorem bound_group {I : Type} (t : Shape) (b : I → Box s)
    (ht : ∀ i, shape (b i) = t)
    (hd : ∀ i j, (∃ y, y ∈ cylinder (b i) ∧ y ∈ cylinder (b j)) → i = j) : #I ≤ κ := by
  have hex (i : I) : ∃ x : (a : t.1) → Point s,
      (∀ a, (x a).tag = (t.2 a).1) ∧
      ∀ y : ℕ → Point s, (∀ a : t.1, y a ∈ (x a).basic (t.2 a).2) →
        y ∈ cylinder (b i) := by
    rw [← ht i]
    exact ⟨fun a ↦ ((b i).2 a).1, fun _ ↦ rfl, fun _ h ↦ mem_iInter.mpr h⟩
  choose x hx hx' using hex
  let J := Σ a : t.1, Fin ((t.2 a).1.length + 1)
  let F (i : I) (j : J) := (x i j.1).condition (t.2 j.1).2 j.2
  have he (i j : I) (h : ∀ a, ∃ p, F i a ≤ p ∧ F j a ≤ p) : i = j := by
    choose f hf hg using h
    have ho (a : t.1) := Point.next_layer (s := s) (t.2 a).1 (t.2 a).2
      (fun l ↦ f ⟨a, l⟩)
    choose y hy using ho
    obtain ⟨z⟩ := (inferInstance : Nonempty (Point s))
    let w (l : ℕ) := if h : l ∈ t.1 then y ⟨l, h⟩ else z
    have hw (a : t.1) : w a = y a := by simp [w, a.property]
    refine hd i j ⟨w, hx' i _ (fun a ↦ ?_), hx' j _ (fun a ↦ ?_)⟩
    · rw [hw]
      exact hy a _ (hx i a) (fun l ↦ hf ⟨a, l⟩)
    · rw [hw]
      exact hy a _ (hx j a) (fun l ↦ hg ⟨a, l⟩)
  have hi : Injective F := fun i j hij ↦ he i j fun a ↦
    ⟨F j a, (congrFun hij a).le, le_rfl⟩
  rw [← mk_range_eq F hi]
  by_contra! h
  obtain ⟨_, ⟨i, rfl⟩, _, ⟨j, rfl⟩, hne, hj⟩ := s.merge _ h
  exact hne (congrArg F (he i j hj))

private theorem cells_le (s : Scheme κ μ) : cellularity (ℕ → Point s) ≤ κ := by
  rw [cellularity_le_iff s.countable_le]
  intro U ho hd
  have hex (u : U) : ∃ b : Box s, cylinder b ⊆ u.val := by
    obtain ⟨x, hx⟩ := (ho _ u.property).2
    obtain ⟨_, ⟨b, rfl⟩, _, h⟩ := (cylinder_basis s).exists_subset_of_mem_open hx
      (ho _ u.property).1
    exact ⟨b, h⟩
  choose b hb using hex
  let f (u : U) := shape (b u)
  refine (mk_le_mk_mul_of_mk_preimage_le (c := κ) f ?_).trans
    (Cardinal.mul_le_of_le s.countable_le (mk_le_aleph0.trans s.countable_le) le_rfl)
  intro t
  let I := ↥(f ⁻¹' {t})
  apply bound_group t (fun u : I ↦ b u.val) (fun u ↦ u.property)
  rintro u v ⟨y, hy, hz⟩
  by_contra hne
  have hdisj := hd u.val.property v.val.property
    (fun he ↦ hne (Subtype.ext (Subtype.ext he)))
  exact Set.disjoint_left.mp hdisj (hb u.val hy) (hb v.val hz)

/-- A countable power preserves density, weight and first countability,
and still satisfies the original bound on cellularity. -/
theorem power_bounds (s : Scheme κ μ) (hd : density (Point s) = μ) :
    cellularity (ℕ → Point s) ≤ κ ∧ density (ℕ → Point s) = μ ∧
    weight (ℕ → Point s) = μ ∧ character (ℕ → Point s) = ℵ₀ ∧
    card (ℕ → Point s) = μ ^ ℵ₀ := by
  have h : μ ≤ density (ℕ → Point s) := hd.ge.trans
    (density_le_of_continuous_surjective (continuous_apply (0 : ℕ)) (fun x ↦ ⟨fun _ ↦ x, rfl⟩))
  have hw := density_le_weight (ℕ → Point s)
  have := character_eq_aleph0_iff.mp (Point.character_eq s)
  refine ⟨cells_le s, le_antisymm (hw.trans (weight_le s)) h,
    le_antisymm (weight_le s) (h.trans hw), character_eq_aleph0_iff.mpr inferInstance, ?_⟩
  rw [card_eq_mk, mk_arrow, lift_id, lift_id, Point.mk_point, mk_nat]

assert_standard_axioms power_bounds

end TopologyByExample.Cardinals.Layers

end
end _Consolidated_002

-- Source: TopologyByExample.Cardinals.LargePowerSingularWeight
section _Consolidated_003

/-!
# Raising weight with a convergent sequence

Puncture the product with a convergent sequence in selected fibres. The
result projects continuously onto the original space. It is also a
continuous image of countably many disjoint copies of the original space.
This fixes cellularity, density and Lindelöf degree on both sides.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

open Set Function Cardinal TopologicalSpace Filter Topology

namespace TopologyByExample.Cardinals

namespace SequencePuncture

open PunctureSeq

/-- A convergent sequence together with its limit. -/
abbrev K := ↥(insert zeroNat (range unitNat))

/-- The limit of the sequence. -/
def lim : K := ⟨zeroNat, Or.inl rfl⟩

/-- The term indexed by n. -/
def term (n : ℕ) : K := ⟨unitNat n, Or.inr (mem_range_self _)⟩

theorem tends : Tendsto term atTop (𝓝 lim) :=
  tendsto_subtype_rng.mpr tendsto_unitNat

/-- Enumerate the sequence space, starting with its limit. -/
def enum : ℕ → K
  | 0 => lim
  | n + 1 => term n

theorem onto : Surjective enum := by
  rintro ⟨x, rfl | ⟨n, rfl⟩⟩
  · exact ⟨0, rfl⟩
  · exact ⟨n + 1, rfl⟩

instance : Nonempty K := ⟨lim⟩

variable {X : Type} [TopologicalSpace X] [T2Space X]

/-- The vertical sequence above a, with its limit omitted. -/
def seqSet (a : X) : Set (X × K) := {y | y.1 = a ∧ y.2 ≠ lim}

/-- The set deleted from neighbourhoods at the selected limit points. -/
def removed (S : Set X) (x : X × K) : Set (X × K) := by
  classical
  exact if x.2 = lim ∧ x.1 ∈ S then seqSet x.1 else ∅

/-- The carrier with deletions in the fibres selected by `S`. -/
structure Point (S : Set X) where
  /-- The underlying ambient point. -/
  val : (X × K)

variable {S : Set X}

instance : TopologicalSpace (Point S) where
  IsOpen U := ∀ x ∈ U, ∃ V : Set (X × K), IsOpen V ∧ x.val ∈ V ∧
    Point.val ⁻¹' (V \ removed S x.val) ⊆ U
  isOpen_univ := fun _ _ ↦ ⟨univ, isOpen_univ, trivial, subset_univ _⟩
  isOpen_inter U W hU hW x hx := by
    obtain ⟨V, hv, hxv, hvs⟩ := hU x hx.1
    obtain ⟨Z, hz, hxz, hzs⟩ := hW x hx.2
    exact ⟨V ∩ Z, hv.inter hz, ⟨hxv, hxz⟩, fun _ hy ↦
      ⟨hvs ⟨hy.1.1, hy.2⟩, hzs ⟨hy.1.2, hy.2⟩⟩⟩
  isOpen_sUnion F hF x hx := by
    obtain ⟨U, hu, hxu⟩ := mem_sUnion.mp hx
    obtain ⟨V, hv, hxv, hvs⟩ := hF U hu x hxu
    exact ⟨V, hv, hxv, hvs.trans (subset_sUnion_of_mem hu)⟩

omit [T2Space X] in
theorem open_iff {U : Set (Point S)} : IsOpen U ↔
    ∀ x ∈ U, ∃ V : Set (X × K), IsOpen V ∧ x.val ∈ V ∧
      Point.val ⁻¹' (V \ removed S x.val) ⊆ U := Iff.rfl

omit [T2Space X] in
theorem continuous_val : Continuous (Point.val (S := S)) := by
  rw [continuous_def]
  exact fun V hv ↦ open_iff.mpr fun _ hx ↦ ⟨V, hv, hx, fun _ hy ↦ hy.1⟩

instance : T2Space (Point S) :=
  T2Space.of_injective_continuous (by rintro ⟨x⟩ ⟨y⟩ h; cases h; rfl) continuous_val

omit [TopologicalSpace X] [T2Space X] in
theorem removed_lim {a : X} (ha : a ∈ S) :
    removed S (a, lim) = seqSet a := by simp [removed, ha]

omit [TopologicalSpace X] [T2Space X] in
theorem not_removed (x : X × K) : x ∉ removed S x := by
  unfold removed
  split
  · next h => exact fun hx ↦ hx.2 h.1
  · exact notMem_empty _

theorem open_compl_seq {a : X} (ha : a ∈ S) :
    IsOpen ((Point.val (S := S)) ⁻¹' (seqSet a)ᶜ) := by
  apply open_iff.mpr
  rintro ⟨⟨x, t⟩⟩ hx
  by_cases he : x = a
  · subst x
    have ht : t = lim := by_contra fun h ↦ hx ⟨rfl, h⟩
    subst t
    refine ⟨univ, isOpen_univ, trivial, ?_⟩
    exact fun _ hy ↦ (removed_lim ha) ▸ hy.2
  · refine ⟨Prod.fst ⁻¹' ({a}ᶜ : Set X), isClosed_singleton.isOpen_compl.preimage continuous_fst,
      he, ?_⟩
    exact fun _ hy h ↦ hy.1 h.1

theorem open_cut (x : (X × K)) {V : Set (X × K)} (hv : IsOpen V) :
    IsOpen ((Point.val (S := S)) ⁻¹' (V \ removed S x)) := by
  unfold removed
  split
  · next h =>
    exact (hv.preimage continuous_val).inter (open_compl_seq h.2)
  · rw [sdiff_empty]
    exact hv.preimage continuous_val

variable [Infinite X]

private theorem ground_weight (X : Type) [TopologicalSpace X] [Infinite X] :
    weight (X × K) = weight X := by
  rw [weight_prod, weight_eq_aleph0_iff.mpr (inferInstance : SecondCountableTopology K),
    max_eq_left (aleph0_le_weight _)]

/-- Deleting the designated sequence at a single point preserves the upper
bound from the ordinary local base. -/
theorem character_le (h : character X = ℵ₀) (S : Set X) :
    character (Point S) ≤ ℵ₀ := by
  rw [character_le_iff le_rfl]
  intro x
  have hc : character (X × K) ≤ ℵ₀ := by
    rw [character_prod, h, character_eq_aleph0_iff.mpr (inferInstance : FirstCountableTopology K),
      max_self]
  obtain ⟨B, ho, hb, hcard⟩ := (character_le_iff le_rfl).mp hc x.val
  let f (V : Set (X × K)) := Point.val (S := S) ⁻¹' (V \ removed S x.val)
  refine ⟨f '' B, ?_, ?_, mk_image_le.trans hcard⟩
  · rintro _ ⟨V, hv, rfl⟩
    exact ⟨open_cut x.val (ho V hv).1, (ho V hv).2, not_removed x.val⟩
  · intro U hu hx
    obtain ⟨V, hv, hxv, hvs⟩ := open_iff.mp hu x hx
    obtain ⟨W, hw, hwv⟩ := hb V hv hxv
    exact ⟨f W, ⟨W, hw, rfl⟩, fun _ hy ↦ hvs ⟨hwv hy.1, hy.2⟩⟩

/-- The ordinary basic sets and their differences with one selected
sequence form a basis of the required size. -/
theorem weight_le (hS : weight X ≤ #S) : weight (Point S) ≤ #S := by
  have hω := (aleph0_le_weight X).trans hS
  rw [weight_le_iff hω]
  obtain ⟨B, hb, hBC⟩ := exists_basis_mk_le_weight (X × K)
  have hB := hBC.trans ((ground_weight X).le.trans hS)
  let f (V : Set (X × K)) := Point.val (S := S) ⁻¹' V
  let g (p : B × S) := f (p.1.val \ seqSet p.2.val)
  refine ⟨f '' B ∪ range g, isTopologicalBasis_of_isOpen_of_nhds ?_ ?_, ?_⟩
  · rintro _ (⟨V, hv, rfl⟩ | ⟨⟨V, a⟩, rfl⟩)
    · exact (hb.isOpen hv).preimage continuous_val
    · exact ((hb.isOpen V.property).preimage continuous_val).inter (open_compl_seq a.property)
  · intro x U hx hu
    obtain ⟨V, hv, hxv, hvs⟩ := open_iff.mp hu x hx
    obtain ⟨W, hw, hxw, hwv⟩ := hb.exists_subset_of_mem_open hxv hv
    refine ⟨f (W \ removed S x.val), ?_, ⟨hxw, not_removed x.val⟩, ?_⟩
    · unfold removed
      split
      · next h => exact Or.inr ⟨(⟨W, hw⟩, ⟨x.val.1, h.2⟩), rfl⟩
      · rw [sdiff_empty]
        exact Or.inl ⟨W, hw, rfl⟩
    · exact fun _ hy ↦ hvs ⟨hwv hy.1, hy.2⟩
  · have hprod : #(B × S) ≤ #S := by
      rw [mk_prod, lift_id, lift_id]
      exact (mul_le_mul' hB le_rfl).trans (mul_eq_self hω).le
    exact (mk_union_le _ _).trans ((add_le_add (mk_image_le.trans hB)
      (mk_range_le.trans hprod)).trans (add_eq_self hω).le)

/-- Two fibres cannot choose both the same punctured basic set and the
same ambient basic set. -/
theorem weight_ge (hS : weight X < #S) : #S ≤ weight (Point S) := by
  obtain ⟨B, hb, hBC⟩ := exists_basis_mk_le_weight (Point S)
  obtain ⟨D, hd, he⟩ := exists_basis_mk_le_weight (X × K)
  have choose_pair (a : S) : ∃ (U : B) (V : D),
      U.val ⊆ Point.val ⁻¹' (seqSet a.val)ᶜ ∧ (a.val, lim) ∈ V.val ∧
        Point.val ⁻¹' (V.val \ seqSet a.val) ⊆ U.val := by
    let x : Point S := ⟨(a.val, lim)⟩
    have hx : x ∈ Point.val ⁻¹' (seqSet a.val)ᶜ := fun h ↦ h.2 rfl
    obtain ⟨U, hu, hxu, hus⟩ := hb.exists_subset_of_mem_open hx (open_compl_seq a.property)
    obtain ⟨W, hw, hxw, hws⟩ := open_iff.mp (hb.isOpen hu) x hxu
    obtain ⟨V, hv, hxv, hvw⟩ := hd.exists_subset_of_mem_open hxw hw
    refine ⟨⟨U, hu⟩, ⟨V, hv⟩, hus, hxv, ?_⟩
    change Point.val ⁻¹' (W \ removed S ((a.val, lim))) ⊆ U at hws
    rw [removed_lim a.property] at hws
    exact fun _ hy ↦ hws ⟨hvw hy.1, hy.2⟩
  choose U V hU hV hsub using choose_pair
  have hinj : Injective (fun a : S ↦ (U a, V a)) := by
    intro a b h
    have hu : U a = U b := congrArg Prod.fst h
    have hv : V a = V b := congrArg Prod.snd h
    by_contra hne
    let f : K → X × K := fun t ↦ (b.val, t)
    have hf : Continuous f := continuous_const.prodMk continuous_id
    have ho := (hd.isOpen (V a).property).preimage hf
    have hzero : lim ∈ f ⁻¹' (V a).val := hv.symm ▸ hV b
    obtain ⟨n, hn⟩ := (tends.eventually (ho.mem_nhds hzero)).exists
    let y : Point S := ⟨f (term n)⟩
    have hy : y.val ∉ seqSet a.val := fun h ↦ hne (Subtype.ext h.1.symm)
    have hyb : y ∈ (U b).val := hu ▸ hsub a ⟨hn, hy⟩
    exact hU b hyb ⟨rfl, fun he ↦ unitNat_ne_zeroNat n (congrArg Subtype.val he)⟩
  have hle : #S ≤ weight (Point S) * weight X := by
    refine (mk_le_of_injective hinj).trans ?_
    rw [mk_prod, lift_id, lift_id]
    exact mul_le_mul' hBC (he.trans (ground_weight X).le)
  rw [mul_eq_max (aleph0_le_weight _) (aleph0_le_weight X)] at hle
  exact (le_max_iff.mp hle).resolve_right hS.not_ge

/-- Cover the refined product by the countably many horizontal copies of X. -/
def cover (x : ℕ × X) : Point S := ⟨x.2, enum x.1⟩

omit [TopologicalSpace X] [T2Space X] [Infinite X] in
theorem surjective_cover (S : Set X) : Surjective (cover (S := S)) := by
  rintro ⟨x, t⟩
  obtain ⟨n, rfl⟩ := onto t
  exact ⟨(n, x), rfl⟩

omit [T2Space X] [Infinite X] in
theorem continuous_cover (S : Set X) : Continuous (cover (S := S)) := by
  rw [continuous_def]
  intro U hu
  apply isOpen_iff_forall_mem_open.mpr
  rintro ⟨n, x⟩ hx
  obtain ⟨V, hv, hxv, hsub⟩ := open_iff.mp hu _ hx
  let f (y : X) := (y, enum n)
  have hf : Continuous f := continuous_id.prodMk continuous_const
  refine ⟨{n} ×ˢ (f ⁻¹' V), ?_, (isOpen_discrete _).prod (hv.preimage hf), rfl, hxv⟩
  rintro ⟨m, y⟩ ⟨hm, hy⟩
  change m = n at hm
  subst m
  refine hsub (a := cover (n, y)) ⟨hy, ?_⟩
  unfold removed
  split
  · next h => exact fun hz ↦ hz.2 h.1
  · exact notMem_empty _

instance (S : Set X) : Infinite (Point S) :=
  Infinite.of_surjective (fun x : Point S ↦ x.val.1) (fun a ↦ ⟨⟨a, lim⟩, rfl⟩)

theorem vec (S : Set X) (hw : weight X < #S) (hf : character X = ℵ₀) :
    classicSixVec (Point S) =
      ![cellularity X, density X, #S, lindelofDegree X, ℵ₀, card X] := by
  let p (u : Point S) := u.val.1
  have hp : Continuous p := continuous_fst.comp continuous_val
  have hs : Surjective p := fun a ↦ ⟨⟨a, lim⟩, rfl⟩
  have hω : card ℕ = ℵ₀ := card_eq_aleph0_iff.mpr inferInstance
  have hc : cellularity (Point S) = cellularity X := by
    refine le_antisymm ((cellularity_le_of_continuous_surjective (continuous_cover S)
      (surjective_cover S)).trans ?_) (cellularity_le_of_continuous_surjective hp hs)
    rw [cellularity_prod_discrete_left, hω, max_eq_right (aleph0_le_cellularity X)]
  have hd : density (Point S) = density X := by
    refine le_antisymm ((density_le_of_continuous_surjective (continuous_cover S)
      (surjective_cover S)).trans ?_) (density_le_of_continuous_surjective hp hs)
    rw [density_prod_discrete_left, hω, max_eq_right (aleph0_le_density X)]
  have hL : lindelofDegree (Point S) = lindelofDegree X := by
    refine le_antisymm ((lindelofDegree_le_of_continuous_surjective (continuous_cover S)
      (surjective_cover S)).trans ?_) (lindelofDegree_le_of_continuous_surjective hp hs)
    rw [lindelofDegree_prod_discrete_left, hω, max_eq_right (aleph0_le_lindelofDegree X)]
  have hk : card (Point S) = card X := by
    have : Countable K := ((Set.countable_range unitNat).insert zeroNat).to_subtype
    let e : Point S ≃ X × K := ⟨Point.val, Point.mk, fun _ ↦ rfl, fun _ ↦ rfl⟩
    rw [card_congr e, card_prod, card_eq_aleph0_iff.mpr this, max_eq_left (aleph0_le_card X)]
  have hw' := le_antisymm (weight_le hw.le) (weight_ge hw)
  have hf' := le_antisymm (character_le hf S) (aleph0_le_character _)
  funext i
  fin_cases i <;> simp [classicSixVec, hc, hd, hL, hk, hw', hf']

end SequencePuncture

/-- All intermediate weights can be attained without changing the other five values. -/
theorem SingularTests.exists_weight {X : Type} [TopologicalSpace X] [Infinite X] [T2Space X]
    {c μ L θ ν : Cardinal.{0}} (hv : classicSixVec X = ![c, μ, μ, L, ℵ₀, θ])
    (hμ : μ < ν) (hs : ν ≤ θ) :
    ∃ (Y : Type) (_ : TopologicalSpace Y), Infinite Y ∧ T2Space Y ∧
      classicSixVec Y = ![c, μ, ν, L, ℵ₀, θ] := by
  have hX : #X = θ := (card_eq_mk (X := X)).symm.trans (congrFun hv 5)
  obtain ⟨S, he⟩ := le_mk_iff_exists_set.mp (hs.trans_eq hX.symm)
  have hw : weight X < #S := (show weight X = μ from congrFun hv 2).trans_lt (hμ.trans_eq he.symm)
  refine ⟨SequencePuncture.Point S, inferInstance, inferInstance, inferInstance, ?_⟩
  rw [SequencePuncture.vec S hw (congrFun hv 4), he, show cellularity X = c from congrFun hv 0,
    show density X = μ from congrFun hv 1, show lindelofDegree X = L from congrFun hv 3,
    show card X = θ from congrFun hv 5]

assert_standard_axioms SingularTests.exists_weight

end TopologyByExample.Cardinals

end
end _Consolidated_003

-- Source: TopologyByExample.Cardinals.LargePowerSingularArithmetic
section _Consolidated_004

/-!
# Density at the first singular cardinal

Below ℵ_ω every uncountable cardinal is regular. The bounded sequence
argument therefore applies without extra cardinal arithmetic. A
first-countable Hausdorff space of size above the continuum and at most
ℵ_ω has density equal to its cardinality.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section

open Cardinal Set

namespace TopologyByExample.Cardinals

/-- All countable powers below a cardinal in this range stay below it. -/
theorem countable_power_lt_of_le_alephOmega {μ : Cardinal.{0}} (hc : 𝔠 < μ)
    (hm : μ ≤ aleph.{0} Ordinal.omega0) {κ : Cardinal.{0}} (hk : κ < μ) :
    κ ^ ℵ₀ < μ := by
  rcases le_or_gt κ 𝔠 with h | h
  · exact lt_of_le_of_lt ((power_le_power_right h).trans_eq continuum_power_aleph0) hc
  have hr {ν : Cardinal.{0}} (hn : 𝔠 < ν) (hnk : ν ≤ κ) : ℵ₀ < ν.ord.cof := by
    have hreg : ν.IsRegular := IsRegular.of_not_isSingular (aleph0_le_continuum.trans hn.le)
      (fun hs ↦ (hnk.trans_lt hk).not_ge (hm.trans hs.aleph_omega0_le))
    rw [hreg.cof_ord]
    exact aleph0_lt_continuum.trans hn
  exact lt_of_le_of_lt ((countable_power_le_of_singular h
    (fun _ hn hnk he ↦ ((hr hn hnk).ne' he).elim)).2 (hr h le_rfl)) hk

theorem countable_power_lt_alephOmega (hc : (𝔠 : Cardinal.{0}) < aleph.{0} Ordinal.omega0)
    {κ : Cardinal.{0}} (hk : κ < aleph.{0} Ordinal.omega0) :
    κ ^ ℵ₀ < aleph.{0} Ordinal.omega0 :=
  countable_power_lt_of_le_alephOmega hc le_rfl hk

/-- In this range Pospíšil's bound determines density exactly. -/
theorem density_eq_card_of_le_alephOmega (X : Type) [TopologicalSpace X] [T2Space X]
    (hχ : character X = ℵ₀) (hc : 𝔠 < card X) (hm : card X ≤ aleph.{0} Ordinal.omega0) :
    density X = card X := by
  refine le_antisymm (density_le_card X) (le_of_not_gt fun hd ↦ ?_)
  have hs := card_le_density_pow_character X
  rw [hχ] at hs
  exact (countable_power_lt_of_le_alephOmega hc hm hd).not_ge hs

/-- Simultaneous high splits and the level bounds persist upon restriction. -/
theorem SingularTests.Family.restrict {ν μ : Cardinal.{0}} (f : SingularTests.Family ν)
    (hm : μ ≤ ν) : Nonempty (SingularTests.Family μ) := by
  obtain ⟨S, hS⟩ := le_mk_iff_exists_set.mp (hm.trans_eq f.mk_B.symm)
  let B := Subtype.val '' S
  have hs : B ⊆ f.B := image_subset_iff.mpr (fun b _ ↦ b.property)
  let e : B ↪ f.B := Set.embeddingOfSubset _ _ hs
  refine ⟨f.color, B, (mk_image_eq_of_injOn _ _ Subtype.val_injective.injOn).trans hS, ?_, ?_⟩
  · intro i
    refine le_trans (mk_le_mk_of_subset ?_) (f.prefixes i)
    rintro _ ⟨b, rfl⟩
    exact ⟨e b, rfl⟩
  · intro J _ E hE n
    let g (x : J → B) : J → f.B := fun j ↦ e (x j)
    have hi : Function.Injective g := fun _ _ h ↦ funext (fun j ↦ e.injective (congrFun h j))
    have hlarge : aleph 1 < #(g '' E) := by rwa [mk_image_eq_of_injOn _ _ hi.injOn]
    obtain ⟨_, ⟨x, hx, rfl⟩, _, ⟨y, hy, rfl⟩, hne, hh⟩ := f.rich _ hlarge n
    exact ⟨x, hx, y, hy, fun h ↦ hne (congrArg g h), hh⟩

assert_standard_axioms density_eq_card_of_le_alephOmega
assert_standard_axioms SingularTests.Family.restrict

end TopologyByExample.Cardinals

end
end _Consolidated_004

-- Source: TopologyByExample.Cardinals.LargePowerSingularVec
section _Consolidated_005

/-!
# The layered space from a family with small levels

When the number of branches is greater than continuum and at most ℵ_ω,
the first-countable bound on cardinality gives the density exactly. A
discrete summand of size ℵ₁ pins down cellularity and Lindelöf degree.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

open Cardinal

namespace TopologyByExample.Cardinals.SingularTests

open Layers

variable {μ : Cardinal.{0}}

theorem density_eq (f : Family μ) (h : aleph 1 ≤ μ) (hc : 𝔠 < μ)
    (hm : μ ≤ aleph Ordinal.omega0) : density (Point (scheme h f)) = μ := by
  exact (density_eq_card_of_le_alephOmega _ (Point.character_eq (scheme h f))
    (hc.trans_eq (Point.card_eq _).symm) ((Point.card_eq _).le.trans hm)).trans (Point.card_eq _)

/-- First-countable spaces with cellularity and Lindelöf degree ℵ₁ and
density, weight and size all equal to the number of branches. -/
theorem exists_base (f : Family μ) (hc : 𝔠 < μ) (hm : μ ≤ aleph Ordinal.omega0) :
    ∃ (X : Type) (_ : TopologicalSpace X), Infinite X ∧ T2Space X ∧
      classicSixVec X = ![aleph 1, μ, μ, aleph 1, ℵ₀, μ] := by
  have h := aleph_one_le_continuum.trans hc.le
  have := DiscreteCard.infinite (aleph0_le_aleph (1 : Ordinal.{0}))
  exact ⟨Point (scheme h f) ⊕ DiscreteCard (aleph 1), inferInstance, inferInstance,
    inferInstance, vec _ (density_eq f h hc hm)⟩

assert_standard_axioms exists_base

end TopologyByExample.Cardinals.SingularTests

end
end _Consolidated_005

-- Source: TopologyByExample.Cardinals.LargePowerSingularRefine
section _Consolidated_006

/-!
# Closing finite cylinders under witnesses for large covering degree

For a cover of a countable power, call a set bad if no small subfamily
covers it. Given a small collection of tests on the factor, a bad cylinder
has a point where every further refinement by these tests stays bad.
Adjoin the singleton tests at all coordinates of one such point for each
bad cylinder. Iterate countably often. Each finite cylinder over the
enlarged collection occurs at a finite stage. Its witness then uses only
points for which we have singleton tests.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

open Set Cardinal

namespace TopologyByExample.Cardinals.SingularTests

variable {X : Type} {κ : Cardinal.{0}}

/-- A subset which cannot be covered by at most κ members of U. -/
def Bad (κ : Cardinal.{0}) (U : Set (Set X)) (V : Set X) : Prop :=
  ¬ ∃ W ⊆ U, #W ≤ κ ∧ V ⊆ ⋃₀ W

private theorem avoid_good (hk : ℵ₀ ≤ κ) {U : Set (Set X)} {V : Set X}
    (hv : Bad κ U V) {B : Set (Set X)} (hb : #B ≤ κ) :
    ∃ x ∈ V, ∀ W ∈ B, x ∈ W → Bad κ U (V ∩ W) := by
  classical
  let G := {W ∈ B | ¬Bad κ U (V ∩ W)}
  have hg : #G ≤ κ := (mk_le_mk_of_subset (sep_subset _ _)).trans hb
  have sub (w : G) : ∃ F ⊆ U, #F ≤ κ ∧ V ∩ w.val ⊆ ⋃₀ F := not_not.mp w.property.2
  choose F hs hm hc using sub
  by_contra! h
  refine hv ⟨⋃ w, F w, iUnion_subset hs, (mk_iUnion_le _).trans
    ((mul_le_mul' hg (ciSup_le' hm)).trans_eq (mul_eq_self hk)), ?_⟩
  intro x hx
  obtain ⟨W, hw, hxw, he⟩ := h x hx
  obtain ⟨w, hwf, hxw'⟩ := mem_sUnion.mp (hc ⟨W, hw, he⟩ ⟨hx, hxw⟩)
  exact mem_sUnion.mpr ⟨w, mem_iUnion.mpr ⟨_, hwf⟩, hxw'⟩

/-- Restrict an initial block of coordinates independently. -/
def box {n : ℕ} (p : Fin n → Set X) : Set (ℕ → X) := {x | ∀ i, x i.val ∈ p i}

private def boxes (B : Set (Set X)) : Set (Set (ℕ → X)) :=
  {V | ∃ n : ℕ, ∃ p : Fin n → Set X, (∀ i, p i ∈ B) ∧ V = box p}

private theorem mk_boxes_le (hk : ℵ₀ ≤ κ) {B : Set (Set X)} (hb : #B ≤ κ) :
    #(boxes B) ≤ κ := by
  let g (p : Σ n : ℕ, Fin n → B) := box (fun i ↦ (p.2 i).val)
  have hs : boxes B ⊆ range g := by
    rintro _ ⟨n, p, hp, rfl⟩
    exact ⟨⟨n, fun i ↦ ⟨_, hp i⟩⟩, rfl⟩
  refine (mk_le_mk_of_subset hs).trans (mk_range_le.trans ?_)
  rw [mk_sigma]
  refine (sum_le_mk_mul_iSup _).trans
    ((mul_le_mul' (mk_nat.le.trans hk) (ciSup_le' ?_)).trans_eq (mul_eq_self hk))
  intro n
  rw [mk_arrow, lift_id, lift_id]
  exact (power_le_power_right hb).trans (pow_le hk (lt_aleph0_of_finite _))

private theorem close_boxes (hk : ℵ₀ ≤ κ) {T : Set (Set X)} (ht : #T ≤ κ)
    (g : Set (ℕ → X) → ℕ → X) :
    ∃ B : Set (Set X), T ⊆ B ∧ #B ≤ κ ∧
      ∀ V ∈ boxes B, ∀ j, {g V j} ∈ B := by
  let add (C : Set (Set X)) := C ∪ ⋃ v : boxes C, range (fun j ↦ ({g v.val j} : Set X))
  let F : ℕ → Set (Set X) := Nat.rec T (fun _ C ↦ add C)
  have hmono : Monotone F := monotone_nat_of_le_succ fun _ ↦ subset_union_left
  have hm (n : ℕ) : #↥(F n) ≤ κ := by
    induction n with
    | zero => exact ht
    | succ n ih =>
      have h : #(⋃ v : boxes (F n), range (fun j ↦ ({g v.val j} : Set X))) ≤ κ :=
        (mk_iUnion_le _).trans ((mul_le_mul' (mk_boxes_le hk ih)
          (ciSup_le' fun _ ↦ mk_range_le.trans (mk_nat.le.trans hk))).trans_eq
            (mul_eq_self hk))
      exact (mk_union_le _ _).trans ((add_le_add ih h).trans_eq (add_eq_self hk))
  refine ⟨⋃ n, F n, subset_iUnion F 0, (mk_iUnion_le _).trans
    ((mul_le_mul' (mk_nat.le.trans hk) (ciSup_le' hm)).trans_eq (mul_eq_self hk)), ?_⟩
  rintro _ ⟨n, p, hp, rfl⟩ j
  choose m h using fun i ↦ mem_iUnion.mp (hp i)
  obtain ⟨k, hk⟩ := (finite_range m).bddAbove
  have hbox : box p ∈ boxes (F k) :=
    ⟨n, p, fun i ↦ hmono (hk (mem_range_self i)) (h i), rfl⟩
  exact mem_iUnion.mpr ⟨k + 1, Or.inr
    (mem_iUnion.mpr ⟨⟨box p, hbox⟩, mem_range_self j⟩)⟩

/-- If a power has a large cover, select a point x such that each finite
test around it has a witness y whose coordinate singletons are available.
Every additional basic test at y still fails to give a small subcover. -/
theorem bad_boxes (hk : ℵ₀ ≤ κ) {T : Set (Set X)} (ht : #T ≤ κ)
    {U : Set (Set (ℕ → X))} (hu : Bad κ U univ) :
    ∃ (B : Set (Set X)) (x : ℕ → X), T ⊆ B ∧
      ∀ (n : ℕ) (p : Fin n → Set X), (∀ i, p i ∈ B) → x ∈ box p →
        ∃ y ∈ box p, (∀ j, {y j} ∈ B) ∧
          ∀ q : Fin n → Set X, (∀ i, q i ∈ T) → y ∈ box q →
            Bad κ U (box p ∩ box q) := by
  classical
  have htest := mk_boxes_le hk ht
  obtain ⟨w, _⟩ := avoid_good hk hu htest
  have witness (V : Set (ℕ → X)) : ∃ y, Bad κ U V →
      y ∈ V ∧ ∀ W ∈ boxes T, y ∈ W → Bad κ U (V ∩ W) := by
    by_cases hv : Bad κ U V
    · obtain ⟨y, hy⟩ := avoid_good hk hv htest
      exact ⟨y, fun _ ↦ hy⟩
    exact ⟨w, fun h ↦ (hv h).elim⟩
  choose g hg using witness
  obtain ⟨B, hs, hb, hcl⟩ := close_boxes hk ht g
  obtain ⟨x, _, hx⟩ := avoid_good hk hu (mk_boxes_le hk hb)
  refine ⟨B, x, hs, fun n p hp hxp ↦ ?_⟩
  have hv : box p ∈ boxes B := ⟨n, p, hp, rfl⟩
  have hbad : Bad κ U (box p) := by simpa only [univ_inter] using hx _ hv hxp
  obtain ⟨hy, hy'⟩ := hg _ hbad
  exact ⟨_, hy, hcl _ hv, fun q hq ↦ hy' _ ⟨n, q, hq, rfl⟩⟩

assert_standard_axioms bad_boxes

end TopologyByExample.Cardinals.SingularTests

end
end _Consolidated_006

-- Source: TopologyByExample.Cardinals.LargePowerSingularGeneric
section _Consolidated_007

/-!
# A test criterion for small Lindelöf degree in a countable power

For each coordinate, either the chosen point has an available singleton
test, or each stage gives a different point in its current test. Move to
a later test excluding that different point. A limit in the latter case
must work even when replacing the approximating points by arbitrary
members of the corresponding later tests. Every point of a bad cylinder
can then be approximated in the relevant coordinates, giving a contradiction
to the cover at the resulting limit point.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

open Set Cardinal Filter Topology

namespace TopologyByExample.Cardinals.SingularTests

variable {X I : Type} [LinearOrder I] [Nonempty I] {κ : Cardinal.{0}}

/-- A witness in each finite cylinder, with a later test separating
all the coordinates where a singleton is unavailable. -/
private theorem steps (hk : ℵ₀ ≤ κ) (P : X → I → Set X)
    (hp : ∀ x i, x ∈ P x i)
    (hs : ∀ x y, x ≠ y → ∃ i, ∀ j ≥ i, y ∉ P x j)
    {T : Set (Set X)} (ht : #T ≤ κ) (hpt : ∀ x i, P x i ∈ T)
    {U : Set (Set (ℕ → X))} (hu : Bad κ U univ) :
    ∃ (x : ℕ → X) (D : Set X) (s : ℕ → I) (y : ℕ → ℕ → X), Monotone s ∧
      (∀ j, x j ∉ D → ∀ᶠ n in atTop, y n j ∈ P (x j) (s n) ∧
        y n j ∉ P (x j) (s (n + 1))) ∧
      ∀ n, Bad κ U {z | ∀ j < n, (x j ∈ D → z j = x j) ∧
        z j ∈ P (y n j) (s (n + 1))} := by
  classical
  obtain ⟨B, x, hB, hx⟩ := bad_boxes hk ht hu
  let D : Set X := {a | {a} ∈ B}
  let p (n : ℕ) (i : I) (j : Fin n) :=
    if x j.val ∈ D then ({x j.val} : Set X) else P (x j.val) i
  have h (n : ℕ) (i : I) := hx n (p n i)
    (by
      intro j
      unfold p
      split
      · assumption
      exact hB (hpt _ _))
    (by
      intro j
      unfold p
      split
      · exact rfl
      exact hp _ _)
  choose Y hY hD hbad using h
  have next (n : ℕ) (i : I) :
      ∃ k ≥ i, ∀ j < n, x j ∉ D → Y n i j ∉ P (x j) k := by
    let J := {j : Fin n // x j.val ∉ D}
    have hne (j : J) : x j.val.val ≠ Y n i j.val.val := by
      intro he
      exact j.property (he.symm ▸ (show Y n i j.val.val ∈ D from hD n i _))
    choose k hk using fun j : J ↦ hs _ _ (hne j)
    obtain ⟨t, ht⟩ := (finite_range k).bddAbove
    refine ⟨max i t, le_max_left _ _, fun j hj hd ↦ ?_⟩
    let a : J := ⟨⟨j, hj⟩, hd⟩
    exact hk a _ ((ht (mem_range_self a)).trans (le_max_right _ _))
  choose step hle hn using next
  let s : ℕ → I := Nat.rec (Classical.arbitrary I) fun n i ↦ step n i
  refine ⟨x, D, s, fun n ↦ Y n (s n), monotone_nat_of_le_succ fun n ↦ hle n _, ?_, ?_⟩
  · intro j hj
    filter_upwards [eventually_gt_atTop j] with n hjn
    have h := hY n (s n) ⟨j, hjn⟩
    exact ⟨by simpa [p, hj] using h, hn n (s n) j hjn hj⟩
  intro n
  let q (j : Fin n) := P (Y n (s n) j.val) (s (n + 1))
  have hw := hbad n (s n) q (fun _ ↦ hpt _ _) (fun _ ↦ hp _ _)
  rintro ⟨W, hu, hm, hc⟩
  refine hw ⟨W, hu, hm, fun z hz ↦ hc ?_⟩
  intro j hj
  refine ⟨fun he ↦ ?_, hz.2 ⟨j, hj⟩⟩
  have h := hz.1 ⟨j, hj⟩
  simpa [p, he] using h

variable [TopologicalSpace X]

/-- A small collection of separating tests with stable limits gives a
bound on the Lindelöf degree of the countable power. -/
theorem power_lindelof_of_tests (hk : ℵ₀ ≤ κ) (P : X → I → Set X)
    (hp : ∀ x i, x ∈ P x i)
    (hs : ∀ x y, x ≠ y → ∃ i, ∀ j ≥ i, y ∉ P x j)
    {T : Set (Set X)} (ht : #T ≤ κ) (hpt : ∀ x i, P x i ∈ T)
    (hl : ∀ (x : X) (s : ℕ → I) (y : ℕ → X), Monotone s →
      (∀ᶠ n in atTop, y n ∈ P x (s n) ∧ y n ∉ P x (s (n + 1))) →
        ∃ z : X, ∀ u : ℕ → X, (∀ᶠ n in atTop, u n ∈ P (y n) (s (n + 1))) →
          Tendsto u atTop (𝓝 z)) :
    lindelofDegree (ℕ → X) ≤ κ := by
  refine (lindelofDegree_le_iff hk).mpr fun U ho hc ↦ ?_
  suffices h : ¬ Bad κ U univ by
    obtain ⟨W, hs, hm, he⟩ := not_not.mp h
    exact ⟨W, hs, hm, Set.eq_univ_of_forall fun _ ↦ he (mem_univ _)⟩
  intro hu
  obtain ⟨x, D, s, y, hm, hy, hbad⟩ := steps hk P hp hs ht hpt hu
  have hlim (j : ℕ) : ∃ z : X, ∀ u : ℕ → X, (∀ᶠ n in atTop,
      (x j ∈ D → u n = x j) ∧ u n ∈ P (y n j) (s (n + 1))) → Tendsto u atTop (𝓝 z) := by
    by_cases hd : x j ∈ D
    · refine ⟨x j, fun u h ↦ tendsto_const_nhds.congr' ?_⟩
      filter_upwards [h] with n hn
      exact (hn.1 hd).symm
    obtain ⟨z, hz⟩ := hl (x j) s (fun n ↦ y n j) hm (hy j hd)
    exact ⟨z, fun u h ↦ hz u (h.mono fun _ h ↦ h.2)⟩
  choose z hz using hlim
  obtain ⟨V, hv, hV⟩ := mem_sUnion.mp (show z ∈ ⋃₀ U from hc.symm ▸ mem_univ _)
  have ex (n : ℕ) : ∃ u : ℕ → X, u ∉ V ∧ ∀ j < n,
      (x j ∈ D → u j = x j) ∧ u j ∈ P (y n j) (s (n + 1)) := by
    by_contra h
    refine hbad n ⟨{V}, singleton_subset_iff.mpr hv, ?_, ?_⟩
    · rw [mk_singleton]
      exact one_le_aleph0.trans hk
    · rw [sUnion_singleton]
      exact fun u hu ↦ of_not_not fun hn ↦ h ⟨u, hn, hu⟩
  choose u hn hu using ex
  have htu : Tendsto u atTop (𝓝 z) := by
    refine tendsto_pi_nhds.mpr fun j ↦ hz j _ ?_
    filter_upwards [eventually_gt_atTop j] with n hj
    exact hu n j hj
  obtain ⟨n, h⟩ := (htu.eventually ((ho _ hv).eventually_mem hV)).exists
  exact hn n h

assert_standard_axioms power_lindelof_of_tests

end TopologyByExample.Cardinals.SingularTests

end
end _Consolidated_007

-- Source: TopologyByExample.Cardinals.LargePowerSingularLift
section _Consolidated_008

/-!
# Lindelöf degree in the countable power of the layered space

Test ordinary points by the layer tag and a prefix of their branch. Test
special points by singletons. Along a sequence of growing tests excluding
each previous approximation, the union of the initial segments of the
original branch gives a special node. It belongs to the chosen anchors
because it is an actual prefix and the approximations approach it.
Fixing each approximation through the next test keeps the witnessed
split inside this node, so all sequences with these prefixes converge
to the same special point.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

open Set Cardinal Filter Topology

namespace TopologyByExample.Cardinals.SingularTests

open Layers
open NodeTree (Node Near)

variable {μ : Cardinal.{0}} {h : aleph 1 ≤ μ} {f : Family μ}

local instance : Infinite I :=
  aleph0_le_mk_iff.mp ((aleph0_le_aleph _).trans_eq (mk_ord_toType _).symm)

private abbrev X (h : aleph 1 ≤ μ) (f : Family μ) := Layers.Point (scheme h f)

private def checkAt (x : X h f) (i : I) : Set (X h f) :=
  match x.label with
  | .inr _ => {x}
  | .inl a => {y | ∃ b : f.B, y = ⟨x.tag, .inl b⟩ ∧ ∀ j ≤ i, b.val j = a.val j}

private theorem self_checkAt (x : X h f) (i : I) : x ∈ checkAt x i := by
  rcases x with ⟨t, a | s⟩
  · exact ⟨a, rfl, fun _ _ ↦ rfl⟩
  exact rfl

private theorem checkAt_separate (x y : X h f) (hne : x ≠ y) :
    ∃ i, ∀ j ≥ i, y ∉ checkAt x j := by
  rcases x with ⟨t, a | s⟩
  · rcases y with ⟨u, b | v⟩
    · by_cases he : a = b
      · refine ⟨Classical.arbitrary I, fun j _ hy ↦ ?_⟩
        obtain ⟨c, hc, _⟩ := hy
        exact hne (Layers.Point.ext (congrArg Layers.Point.tag hc).symm (congrArg Sum.inl he))
      obtain ⟨i, hi⟩ := Function.ne_iff.mp
        (show (a : f.B).val ≠ (b : f.B).val from fun h ↦ he (Subtype.ext h))
      refine ⟨i, fun j hj hy ↦ ?_⟩
      obtain ⟨c, hc, hcb⟩ := hy
      have hbc : b = c := Sum.inl.inj (congrArg Layers.Point.label hc)
      subst c
      exact hi (hcb i hj).symm
    · refine ⟨Classical.arbitrary I, fun j _ hy ↦ ?_⟩
      obtain ⟨c, hc, _⟩ := hy
      cases hc
  exact ⟨Classical.arbitrary I, fun _ _ hy ↦ hne hy.symm⟩

private theorem small_tests (h : aleph 1 ≤ μ) (f : Family μ) :
    ∃ T : Set (Set (X h f)), #T ≤ aleph 1 ∧ ∀ x i, checkAt x i ∈ T := by
  let Code := Σ i : I, range (fun b : f.B ↦ fun j : Iic i ↦ b.val j.val)
  have hk := aleph0_le_aleph (1 : Ordinal.{0})
  have hc : #Code ≤ aleph 1 := by
    rw [mk_sigma]
    exact (sum_le_mk_mul_iSup _).trans ((mul_le_mul' (mk_ord_toType _).le
      (ciSup_le' f.prefixes)).trans_eq (mul_eq_self hk))
  let g (p : List ℕ × (Code ⊕ f.anchors)) : Set (X h f) :=
    match p.2 with
    | .inr s => {⟨p.1, .inr s⟩}
    | .inl z => {y | ∃ b : f.B, y = ⟨p.1, .inl b⟩ ∧ ∀ j, ∀ hj : j ≤ z.1,
        b.val j = z.2.val ⟨j, hj⟩}
  refine ⟨range g, mk_range_le.trans ?_, fun x i ↦ ?_⟩
  · rw [mk_prod, mk_sum, lift_id, lift_id, lift_id, lift_id]
    exact (mul_le_mul' (mk_le_aleph0.trans hk)
      ((add_le_add hc (mk_anchors_le f)).trans_eq (add_eq_self hk))).trans_eq (mul_eq_self hk)
  rcases x with ⟨t, a | s⟩
  · refine ⟨(t, .inl ⟨i, _, mem_range_self (a : f.B)⟩), ?_⟩
    ext y
    simp [g, checkAt]
  exact ⟨(t, .inr s), rfl⟩

private theorem node_basic (t : List ℕ) (b : f.anchors) (n : ℕ) :
    ∃ i ∈ b.val.dom, ∀ c : f.B, Near b.val i c.val →
      (⟨t, .inl c⟩ : X h f) ∈ Layers.Point.basic (⟨t, .inr b⟩ : X h f) n := by
  obtain ⟨i, hi, he⟩ := Layers.Branches.realizes_node (f := input h f) b.property n
  refine ⟨i, hi, fun c hc ↦ ?_⟩
  obtain ⟨m, hm⟩ := he c hc
  apply Layers.Point.captured (m := m)
  change Layers.Branches.test (f := input h f) (.inr b) n ≤
    Layers.Branches.test (f := input h f) (.inl c) m
  intro d hd
  obtain rfl := Finset.mem_singleton.mp hd
  refine ⟨_, Finset.mem_singleton_self _, ?_⟩
  rintro ⟨a, l⟩ ⟨hl, rfl⟩
  obtain ⟨j, hj, hsplit, hlt⟩ := hm.2.2
  exact ⟨hm.1.trans hl, hm.2.1, j, hj, hsplit, hlt.trans_le hl⟩

private theorem stable_limit (x : X h f) (s : ℕ → I) (y : ℕ → X h f) (hs : Monotone s)
    (hy : ∀ᶠ n in atTop, y n ∈ checkAt x (s n) ∧ y n ∉ checkAt x (s (n + 1))) :
    ∃ z : X h f, ∀ u : ℕ → X h f, (∀ᶠ n in atTop, u n ∈ checkAt (y n) (s (n + 1))) →
      Tendsto u atTop (𝓝 z) := by
  classical
  rcases x with ⟨t, a | v⟩
  case inr =>
    obtain ⟨n, h₁, h₂⟩ := hy.exists
    exact (h₂ h₁).elim
  let R := {i : I | ∃ n, i ≤ s n}
  let p : Node I := ⟨R, fun i ↦ if i ∈ R then a.val i else false,
    ⟨s, fun _ ↦ Iff.rfl⟩, fun _ hi ↦ ite_eq_right hi⟩
  have he (i : I) (hi : i ∈ p.dom) : p.bits i = a.val i := ite_eq_left hi
  have hall (i : I) (hi : i ∈ p.dom) : ∀ᶠ n in atTop,
      ∀ w ∈ checkAt (y n) (s (n + 1)), ∃ c : f.B, w = ⟨t, .inl c⟩ ∧ Near p i c.val := by
    obtain ⟨k, hk⟩ := hi
    filter_upwards [hy, eventually_ge_atTop k] with n hn hkn
    obtain ⟨b, hb, ha⟩ := hn.1
    have hd : ∃ j ≤ s (n + 1), b.val j ≠ a.val j := by
      by_contra! ho
      exact hn.2 ⟨b, hb, ho⟩
    obtain ⟨j, hj, hd⟩ := hd
    rw [hb]
    intro w hw
    obtain ⟨c, hc, he'⟩ := hw
    refine ⟨c, hc, fun l hl ↦ ?_, j, ⟨n + 1, hj⟩, ?_⟩
    · have hle := hl.trans (hk.trans (hs hkn))
      exact (he' l (hle.trans (hs (Nat.le_succ _)))).trans
        ((ha l hle).trans (he l (p.mem_of_le ⟨k, hk⟩ hl)).symm)
    · rw [he' j hj, he j ⟨n + 1, hj⟩]
      exact hd
  have hp : p ∈ f.anchors := by
    refine ⟨⟨a, fun i hi ↦ (he i hi).symm⟩, fun i hi ↦ ?_⟩
    obtain ⟨n, hn⟩ := (hall i hi).exists
    obtain ⟨c, _, hc⟩ := hn _ (self_checkAt _ _)
    exact ⟨c, hc⟩
  let b : f.anchors := ⟨p, hp⟩
  refine ⟨⟨t, .inr b⟩, fun u hu ↦ tendsto_nhds.mpr ?_⟩
  intro V ho hv
  obtain ⟨n, hn⟩ := Layers.Point.open_iff.mp ho _ hv
  obtain ⟨i, hi, h'⟩ := node_basic (h := h) t b n
  filter_upwards [hu, hall i hi] with k hk h
  obtain ⟨c, heq, hc⟩ := h _ hk
  change u k ∈ V
  rw [heq]
  exact hn (h' c hc)

/-- Countable powers of the layered branch space still have small Lindelöf degree. -/
theorem power_lindelof (h : aleph 1 ≤ μ) (f : Family μ) :
    lindelofDegree (ℕ → Layers.Point (scheme h f)) ≤ aleph 1 := by
  obtain ⟨T, ht, hp⟩ := small_tests h f
  exact power_lindelof_of_tests (aleph0_le_aleph _) checkAt self_checkAt checkAt_separate
    ht hp stable_limit

assert_standard_axioms power_lindelof

end TopologyByExample.Cardinals.SingularTests

end
end _Consolidated_008

-- Source: TopologyByExample.Cardinals.LargePowerSingularProduct
section _Consolidated_009

/-!
# The six cardinal functions of the layered countable power

The first-countable layered space has density and weight equal to its
size. The countable power preserves these values and keeps cellularity
and Lindelöf degree at most ℵ₁, but its cardinality is the countable
power of the number of branches. At ℵ_ω this is a strict increase.
A discrete summand of size ℵ₁ gives exact values for the two bounds.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

open Cardinal

namespace TopologyByExample.Cardinals.SingularTests

open Layers

/-- The countable power realises a jump in size at the first singular cardinal. -/
theorem exists_product {μ : Cardinal.{0}} (f : Family μ) (hc : 𝔠 < μ)
    (hm : μ ≤ aleph Ordinal.omega0) :
    ∃ (X : Type) (_ : TopologicalSpace X), Infinite X ∧ T2Space X ∧
      classicSixVec X = ![aleph 1, μ, μ, aleph 1, ℵ₀, μ ^ ℵ₀] := by
  have h := aleph_one_le_continuum.trans hc.le
  have hk := aleph0_le_aleph (1 : Ordinal.{0})
  have := DiscreteCard.infinite hk
  obtain ⟨hcell, hd, hw, hχ, hs⟩ := power_bounds _ (density_eq f h hc hm)
  have hl := power_lindelof h f
  have hle : aleph 1 ≤ μ ^ ℵ₀ :=
    h.trans ((hd.ge.trans (density_le_card _)).trans_eq hs)
  refine ⟨(ℕ → Point (scheme h f)) ⊕ DiscreteCard (aleph 1), inferInstance, inferInstance,
    inferInstance, ?_⟩
  funext i
  rw [classicSixVec_sum]
  fin_cases i <;> simp [classicSixVec, hcell, hd, hw, hχ, hs, hl, hle, h,
    DiscreteCard.cellularity_eq hk, DiscreteCard.density_eq hk,
    DiscreteCard.weight_eq hk, DiscreteCard.lindelofDegree_eq hk,
    DiscreteCard.character_eq, DiscreteCard.card_eq hk]

assert_standard_axioms exists_product

end TopologyByExample.Cardinals.SingularTests

end
end _Consolidated_009

-- Source: TopologyByExample.Cardinals.LargePowerSingularLarger
section _Consolidated_010

/-!
# Raising the Lindelöf degree of layered spaces

Keep all positive layers as a dense set and make the bottom layer
closed discrete by a neighbourhood refinement. In larger countable powers,
any dense set of the original density omits enough points for the same
argument. Density of the retained set prevents an increase in cellularity.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

open Set Cardinal Function

namespace TopologyByExample.Cardinals
namespace PlateauDense

variable {X : Type} [TopologicalSpace X] {D : Set X}

theorem cellularity_le_of_dense (hd : Dense D) : cellularity (Point D) ≤ cellularity X := by
  refine (cellularity_le_iff (aleph0_le_cellularity X)).mpr ?_
  intro S ho hdj
  have h (U : S) : ∃ (x : Point D) (V : Set X), IsOpen V ∧ x.val ∈ V ∧ cut x V ⊆ U.val := by
    obtain ⟨x, hx⟩ := (ho _ U.property).2
    exact ⟨x, open_iff.mp (ho _ U.property).1 x hx⟩
  choose x V hv hx hs using h
  have hdisj {U W : S} (hne : U ≠ W) : Disjoint (V U) (V W) := by
    refine disjoint_left.mpr fun z hz hz' ↦ ?_
    obtain ⟨y, hy, hyD⟩ := hd.inter_open_nonempty _ ((hv U).inter (hv W)) ⟨z, hz, hz'⟩
    exact disjoint_left.mp (hdj U.property W.property (fun he ↦ hne (Subtype.ext he)))
      (hs U (a := ⟨y⟩) (Or.inr ⟨hy.1, hyD⟩)) (hs W (Or.inr ⟨hy.2, hyD⟩))
  have hinj : Injective V := by
    intro U W he
    by_contra hne
    exact disjoint_left.mp (hdisj hne) (hx U) (he ▸ hx U)
  rw [← mk_range_eq V hinj]
  refine (cellularity_le_iff (aleph0_le_cellularity X)).mp le_rfl (range V) ?_ ?_
  · rintro _ ⟨U, rfl⟩
    exact ⟨hv U, (x U).val, hx U⟩
  · rintro _ ⟨U, rfl⟩ _ ⟨W, rfl⟩ hne
    exact hdisj (fun h ↦ hne (congrArg V h))

theorem le_density (D : Set X) : density X ≤ density (Point D) := by
  refine density_le_of_continuous_surjective (f := Point.val) (continuous_def.mpr ?_)
    (fun x ↦ ⟨⟨x⟩, rfl⟩)
  intro V hv
  refine open_iff.mpr fun x hx ↦ ⟨V, hv, hx, ?_⟩
  rintro y (rfl | hy)
  · exact hx
  exact hy.1

theorem density_le {μ : Cardinal.{0}} (hm : ℵ₀ ≤ μ) (hd : Dense D) (hD : #D ≤ μ) :
    density (Point D) ≤ μ := by
  refine (density_le_iff hm).mpr ⟨Point.mk '' D, ?_, mk_image_le.trans hD⟩
  rw [dense_iff_inter_open]
  rintro U ho ⟨x, hx⟩
  obtain ⟨V, hv, hxv, hvs⟩ := open_iff.mp ho x hx
  obtain ⟨z, hz, hzd⟩ := hd.inter_open_nonempty V hv ⟨_, hxv⟩
  exact ⟨⟨z⟩, hvs (Or.inr ⟨hz, hzd⟩), z, hzd, rfl⟩

theorem mk_compl_le_lindelofDegree (D : Set X) : #(Dᶜ : Set X) ≤ lindelofDegree (Point D) := by
  let U : Point D → Set (Point D) := fun x ↦ cut x univ
  have hu (x : Point D) : IsOpen (U x) := open_cut x isOpen_univ trivial
  have hcov : (⋃ x, U x) = Set.univ := eq_univ_of_forall fun x ↦ mem_iUnion.mpr ⟨x, Or.inl rfl⟩
  obtain ⟨J, hj, hJ⟩ := exists_indexed_subcover_of_lindelofDegree_le le_rfl hu hcov
  simp only [lift_id] at hj
  have hsub : Dᶜ ⊆ Point.val '' J := by
    intro x hx
    have hmem : (⟨x⟩ : Point D) ∈ ⋃ j ∈ J, U j := hJ.symm ▸ mem_univ _
    obtain ⟨j, hjJ, h⟩ := mem_iUnion₂.mp hmem
    exact h.elim (fun he ↦ ⟨j, hjJ, congrArg Point.val he.symm⟩) fun h' ↦ (hx h'.2).elim
  exact (mk_le_mk_of_subset hsub).trans (mk_image_le.trans hj)

theorem exists_vec [Infinite X] [T2Space X] {κ μ θ : Cardinal.{0}}
    (hk : ℵ₀ ≤ κ) (hkm : κ ≤ μ) (hmt : μ ≤ θ)
    (hc : cellularity X ≤ κ) (hχ : character X = ℵ₀) (hs : card X = θ)
    (D : Set X) (hd : Dense D) (hD : #D ≤ μ) (hcD : θ ≤ #(Dᶜ : Set X)) :
    ∃ (Y : Type) (_ : TopologicalSpace Y) (d : Cardinal.{0}),
      Infinite Y ∧ T2Space Y ∧ density X ≤ d ∧ d ≤ μ ∧
      classicSixVec Y = ![κ, d, θ, θ, ℵ₀, θ] := by
  let e : Point D ≃ X := ⟨Point.val, Point.mk, fun _ ↦ rfl, fun _ ↦ rfl⟩
  have : Infinite (Point D) := Infinite.of_injective _ e.symm.injective
  have hcard : card (Point D) = θ := by rw [card_eq_mk, mk_congr e, ← card_eq_mk, hs]
  have hcell := (cellularity_le_of_dense hd).trans hc
  have hL := le_antisymm ((lindelofDegree_le_card _).trans hcard.le)
    (hcD.trans (mk_compl_le_lindelofDegree D))
  have hχ' := le_antisymm ((character_le D).trans hχ.le) (aleph0_le_character _)
  have hkt := hkm.trans hmt
  have hw := le_antisymm ((weight_le_max_card_character _).trans
    (max_le hcard.le (hχ'.le.trans (hk.trans hkt)))) (hL.ge.trans (lindelofDegree_le_weight _))
  have := DiscreteCard.infinite hk
  refine ⟨Point D ⊕ DiscreteCard κ, inferInstance, max (density (Point D)) κ, inferInstance,
    inferInstance, (le_density D).trans (le_max_left _ _),
    max_le (density_le (hk.trans hkm) hd hD) hkm, ?_⟩
  funext i
  rw [classicSixVec_sum]
  fin_cases i <;> simp [classicSixVec, hcell, hw, hL, hχ', hcard, hkt,
    DiscreteCard.cellularity_eq hk, DiscreteCard.density_eq hk, DiscreteCard.weight_eq hk,
    DiscreteCard.lindelofDegree_eq hk, DiscreteCard.character_eq, DiscreteCard.card_eq hk]

end PlateauDense

namespace Layers
variable {μ θ : Cardinal.{0}}

private theorem dense_positive (s : Scheme (aleph 1) μ) : Dense {x : Point s | x.tag ≠ []} := by
  rw [dense_iff_inter_open]
  rintro U ho ⟨x, hx⟩
  obtain ⟨n, hn⟩ := Point.open_iff.mp ho x hx
  let f (i : Fin (x.tag.length + 1)) := x.condition n i
  obtain ⟨a, ha⟩ := Point.record_surjective s (List.ofFn f)
  let y : Point s := ⟨x.tag ++ [n], .inl a⟩
  refine ⟨y, hn ⟨0, by simp [Point.level, y], ?_, ?_, ?_⟩, by simp [y]⟩
  · intro i hi
    change i < x.tag.length at hi
    simp [Point.intensity, y, List.getElem?_append_left hi, List.getElem?_eq_getElem hi]
  · simp [Point.intensity, y, Point.level]
  · intro i hi
    change i ≤ x.tag.length at hi
    have hy : i < y.level := by simpa [Point.level, y] using hi
    have he : y.condition 0 i = f ⟨i, Nat.lt_succ_of_le hi⟩ := by
      rw [Point.condition, ite_eq_left hy]
      change (Point.record s a)[i]?.getD s.bot = _
      rw [ha, List.getElem?_eq_getElem (by simpa using hi), List.getElem_ofFn]
      rfl
    rw [he]

private theorem exists_same (s : Scheme (aleph 1) μ) :
    ∃ (X : Type) (_ : TopologicalSpace X) (d : Cardinal.{0}), Infinite X ∧ T2Space X ∧
      density (Point s) ≤ d ∧ d ≤ μ ∧ classicSixVec X = ![aleph 1, d, μ, μ, ℵ₀, μ] := by
  let D := {x : Point s | x.tag ≠ []}
  refine PlateauDense.exists_vec s.countable_le s.le le_rfl (Point.cellularity_le s)
    (Point.character_eq s) (Point.card_eq s) D (dense_positive s)
    ((mk_subtype_le _).trans_eq (Point.mk_point s)) (s.mk_A.ge.trans ?_)
  exact mk_le_of_injective (f := fun a : s.A ↦
    (⟨⟨[], .inl a⟩, by simp [D]⟩ : ↥(Dᶜ))) fun _ _ he ↦
      Sum.inl.inj (congrArg Point.label (congrArg Subtype.val he))

/-- Raise the Lindelöf degree to the size of the layer scheme. -/
theorem exists_L_le {L : Cardinal.{0}} (s : Scheme (aleph 1) L) :
    ∃ (X : Type) (_ : TopologicalSpace X) (d w : Cardinal.{0}), Infinite X ∧ T2Space X ∧
      d ≤ L ∧ w ≤ L ∧ classicSixVec X = ![aleph 1, d, w, L, ℵ₀, L] := by
  obtain ⟨X, t, d, hi, ht, _, hd, hv⟩ := exists_same s
  exact ⟨X, t, d, L, hi, ht, hd, le_rfl, hv⟩

/-- A refinement of the layered space or its countable power with maximal
Lindelöf degree, retaining the original density and first countability. -/
theorem exists_largerL (s : Scheme (aleph 1) μ) (hd : density (Point s) = μ)
    (h : θ = μ ∨ θ = μ ^ ℵ₀) :
    ∃ (X : Type) (_ : TopologicalSpace X), Infinite X ∧ T2Space X ∧
      classicSixVec X = ![aleph 1, μ, θ, θ, ℵ₀, θ] := by
  by_cases he : θ = μ
  · subst θ
    obtain ⟨X, t, d, hi, ht, hl, hu, hv⟩ := exists_same s
    rw [le_antisymm hu (hd.ge.trans hl)] at hv
    exact ⟨X, t, hi, ht, hv⟩
  obtain ⟨hc, hd', _, hχ, hs⟩ := power_bounds s hd
  rw [← h.resolve_left he] at hs
  have hmt := hd'.ge.trans ((density_le_card _).trans_eq hs)
  obtain ⟨D, hD, hdD⟩ := exists_dense_mk_le_density (ℕ → Point s)
  have hs' : #(univ : Set (ℕ → Point s)) = θ := by rw [mk_univ, ← card_eq_mk, hs]
  have hlt := (hdD.trans_eq hd').trans_lt ((lt_of_le_of_ne hmt (Ne.symm he)).trans_eq hs'.symm)
  have hcompl : #(Dᶜ : Set (ℕ → Point s)) = θ := by
    simpa only [Set.compl_eq_univ_sdiff] using (mk_sdiff_eq_left infinite_univ hlt).trans hs'
  obtain ⟨X, t, d, hi, ht, hl, hu, hv⟩ := PlateauDense.exists_vec s.countable_le s.le hmt
    hc hχ hs D hD (hdD.trans_eq hd') hcompl.ge
  rw [le_antisymm hu (hd'.ge.trans hl)] at hv
  exact ⟨X, t, hi, ht, hv⟩

assert_standard_axioms exists_L_le
assert_standard_axioms exists_largerL

end Layers
end TopologyByExample.Cardinals

end
end _Consolidated_010

-- Source: TopologyByExample.Cardinals.LargePowerSingularCells
section _Consolidated_011

/-!
# Isolating ordinary labels

One layer suffices to make the cellularity large. Keep the special points as
limits, but isolate all ordinary points. This retains the covering bound.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

open Cardinal Set Function

namespace TopologyByExample.Cardinals

namespace Layers

variable {κ μ : Cardinal.{0}}

/-- A single layer with all ordinary points isolated. -/
structure Cells (s : Scheme κ μ) where
  /-- The label of the point. -/
  val : s.A ⊕ s.S

namespace Cells

variable {s : Scheme κ μ}

/-- At the special points, allow ordinary labels that can pass the current test. -/
def basic (x : Cells s) (n : ℕ) : Set (Cells s) :=
  {y | y = x ∨ (∃ t, x.val = Sum.inr t) ∧ (∃ a, y.val = Sum.inl a) ∧
    ∃ m, s.test x.val n ≤ s.test y.val m}

theorem self_mem (x : Cells s) (n : ℕ) : x ∈ x.basic n := Or.inl rfl

theorem basic_mono (x : Cells s) {n m : ℕ} (h : n ≤ m) : x.basic m ⊆ x.basic n := by
  rintro y (rfl | ⟨hx, hy, k, hk⟩)
  · exact self_mem _ _
  · exact Or.inr ⟨hx, hy, k, (s.mono _ h).trans hk⟩

instance : TopologicalSpace (Cells s) where
  IsOpen U := ∀ x ∈ U, ∃ n, x.basic n ⊆ U
  isOpen_univ _ _ := ⟨0, subset_univ _⟩
  isOpen_inter _ _ hu hv x hx := by
    obtain ⟨m, hm⟩ := hu x hx.1
    obtain ⟨n, hn⟩ := hv x hx.2
    exact ⟨max m n, subset_inter ((basic_mono x (le_max_left _ _)).trans hm)
      ((basic_mono x (le_max_right _ _)).trans hn)⟩
  isOpen_sUnion _ hu x hx := by
    obtain ⟨V, hv, hxv⟩ := mem_sUnion.mp hx
    obtain ⟨n, hn⟩ := hu V hv x hxv
    exact ⟨n, hn.trans (subset_sUnion_of_mem hv)⟩

theorem open_iff {U : Set (Cells s)} :
    IsOpen U ↔ ∀ x ∈ U, ∃ n, x.basic n ⊆ U := Iff.rfl

theorem open_basic (x : Cells s) (n : ℕ) : IsOpen (x.basic n) := by
  apply open_iff.mpr
  rintro y (rfl | h)
  · exact ⟨n, Subset.rfl⟩
  refine ⟨0, ?_⟩
  rintro z (rfl | ⟨⟨t, ht⟩, _⟩)
  · exact Or.inr h
  obtain ⟨a, ha⟩ := h.2.1
  exact absurd (ht.symm.trans ha) (by simp)

theorem extends_test {x y : Cells s} {n : ℕ} (h : y ∈ x.basic n) :
    ∃ m, s.test x.val n ≤ s.test y.val m := by
  rcases h with rfl | h
  · exact ⟨n, le_rfl⟩
  · exact h.2.2

instance : T2Space (Cells s) where
  t2 x y h := by
    obtain ⟨n, hn⟩ := s.separate x.val y.val (fun he ↦ h (by cases x; cases y; cases he; rfl))
    refine ⟨_, _, open_basic x n, open_basic y n, self_mem x n, self_mem y n,
      disjoint_left.mpr ?_⟩
    intro z hx hy
    obtain ⟨a, ha⟩ := extends_test hx
    obtain ⟨b, hb⟩ := extends_test hy
    exact hn (s.test z.val (max a b)) (ha.trans (s.mono _ (le_max_left _ _)))
      (hb.trans (s.mono _ (le_max_right _ _)))

theorem character_eq (s : Scheme κ μ) : character (Cells s) = ℵ₀ := by
  refine le_antisymm ((character_le_iff le_rfl).mpr ?_) (aleph0_le_character _)
  intro x
  refine ⟨range x.basic, ?_, ?_, mk_range_le.trans_eq mk_nat⟩
  · rintro _ ⟨n, rfl⟩
    exact ⟨open_basic x n, self_mem x n⟩
  · intro U hu hx
    obtain ⟨n, hn⟩ := open_iff.mp hu x hx
    exact ⟨_, mem_range_self n, hn⟩

/-- The isolated point carrying the given ordinary label. -/
def ordinary (a : s.A) : Cells s := ⟨.inl a⟩

theorem open_ordinary (a : s.A) : IsOpen ({ordinary a} : Set (Cells s)) := by
  apply open_iff.mpr
  rintro _ (rfl : _ = ordinary a)
  refine ⟨0, ?_⟩
  rintro y (rfl | ⟨⟨_, h⟩, _⟩)
  · rfl
  · cases h

instance : Infinite (Cells s) := by
  have : Infinite s.A := aleph0_le_mk_iff.mp ((s.countable_le.trans s.le).trans_eq s.mk_A.symm)
  exact Infinite.of_injective (ordinary (s := s))
    (fun _ _ he ↦ Sum.inl.inj (congrArg Cells.val he))

theorem card_eq (s : Scheme κ μ) : card (Cells s) = μ := by
  let e : Cells s ≃ s.A ⊕ s.S := ⟨Cells.val, Cells.mk, fun _ ↦ rfl, fun _ ↦ rfl⟩
  rw [card_eq_mk, mk_congr e, mk_sum, lift_id, lift_id, s.mk_A]
  exact le_antisymm ((add_le_add le_rfl (s.mk_S.trans s.le)).trans_eq
    (Cardinal.add_eq_self (s.countable_le.trans s.le))) le_self_add

theorem cellularity_eq (s : Scheme κ μ) : cellularity (Cells s) = μ := by
  refine le_antisymm ((cellularity_le_card _).trans_eq (card_eq s)) ?_
  let f (a : s.A) : Set (Cells s) := {ordinary a}
  have hi : Injective f := fun _ _ h ↦ Sum.inl.inj (congrArg Cells.val (singleton_injective h))
  refine (mk_range_eq f hi |>.trans s.mk_A).ge.trans ?_
  apply mk_le_cellularity
  · rintro _ ⟨a, rfl⟩
    exact ⟨open_ordinary a, singleton_nonempty _⟩
  · rintro _ ⟨a, rfl⟩ _ ⟨b, rfl⟩ hne
    exact disjoint_singleton.mpr fun he ↦ hne (congrArg singleton he)

theorem density_eq (s : Scheme κ μ) : density (Cells s) = μ :=
  le_antisymm ((density_le_card _).trans_eq (card_eq s))
    ((cellularity_eq s).ge.trans (cellularity_le_density _))

theorem weight_eq (s : Scheme κ μ) : weight (Cells s) = μ := by
  refine le_antisymm ((weight_le_max_card_character _).trans ?_)
    ((density_eq s).ge.trans (density_le_weight _))
  rw [card_eq, character_eq, max_eq_left (s.countable_le.trans s.le)]

theorem lindelofDegree_le (s : Scheme κ μ) : lindelofDegree (Cells s) ≤ κ := by
  rw [lindelofDegree_le_iff s.countable_le]
  intro U ho hcov
  have hp (p : s.S) : ∃ u ∈ U, (⟨.inr p⟩ : Cells s) ∈ u :=
    mem_sUnion.mp (hcov.symm ▸ mem_univ _)
  choose v hv hmem using hp
  let R := {a : s.A | ∀ p, ordinary a ∉ v p}
  have hr : #R ≤ κ := by
    by_contra! h
    obtain ⟨p, ha⟩ := s.capture R h
    obtain ⟨n, hn⟩ := open_iff.mp (ho _ (hv p)) _ (hmem p)
    obtain ⟨a, ha, m, hm⟩ := ha n
    exact ha p (hn (Or.inr ⟨⟨p, rfl⟩, ⟨a, rfl⟩, m, hm⟩))
  have hR (a : R) : ∃ u ∈ U, ordinary a.val ∈ u :=
    mem_sUnion.mp (hcov.symm ▸ mem_univ _)
  choose w hw hbw using hR
  refine ⟨range v ∪ range w, union_subset (range_subset_iff.mpr hv) (range_subset_iff.mpr hw),
    (mk_union_le _ _).trans ((add_le_add (mk_range_le.trans s.mk_S)
      (mk_range_le.trans hr)).trans_eq (Cardinal.add_eq_self s.countable_le)), ?_⟩
  refine eq_univ_of_forall ?_
  rintro ⟨a | p⟩
  · by_cases ha : a ∈ R
    · exact mem_sUnion.mpr ⟨_, Or.inr (mem_range_self (⟨a, ha⟩ : R)), hbw _⟩
    · obtain ⟨p, hvp⟩ := not_forall.mp ha
      exact mem_sUnion.mpr ⟨_, Or.inl (mem_range_self p), not_not.mp hvp⟩
  · exact mem_sUnion.mpr ⟨_, Or.inl (mem_range_self p), hmem p⟩

theorem vec (s : Scheme κ μ) :
    classicSixVec (Cells s ⊕ DiscreteCard κ) =
      ![μ, μ, μ, κ, ℵ₀, μ] := by
  have := DiscreteCard.infinite s.countable_le
  funext i
  rw [classicSixVec_sum]
  fin_cases i <;> simp [classicSixVec, cellularity_eq, density_eq, weight_eq,
    lindelofDegree_le, character_eq, card_eq,
    DiscreteCard.cellularity_eq s.countable_le, DiscreteCard.density_eq s.countable_le,
    DiscreteCard.weight_eq s.countable_le, DiscreteCard.lindelofDegree_eq s.countable_le,
    DiscreteCard.character_eq, DiscreteCard.card_eq s.countable_le, s.le]

end Cells

end Layers

/-- A high-splitting family gives maximal cellularity with small Lindelöf degree. -/
theorem SingularTests.exists_cells {μ : Cardinal.{0}} (f : SingularTests.Family μ)
    (h : aleph 1 ≤ μ) : ∃ (X : Type) (_ : TopologicalSpace X), Infinite X ∧ T2Space X ∧
      classicSixVec X = ![μ, μ, μ, aleph 1, ℵ₀, μ] := by
  let s := SingularTests.scheme h f
  have := DiscreteCard.infinite (aleph0_le_aleph 1 : ℵ₀ ≤ (aleph.{0} 1))
  exact ⟨Layers.Cells s ⊕ DiscreteCard (aleph 1), inferInstance, inferInstance,
    inferInstance, Layers.Cells.vec s⟩

assert_standard_axioms SingularTests.exists_cells

end TopologyByExample.Cardinals

end
end _Consolidated_011

-- Source: TopologyByExample.Cardinals.LargePowerSingularSum
section _Consolidated_012

/-!
# Combining first-countable constructions

Partial punctures adjust the weight. An isolated layer raises cellularity
and a dense refinement raises the Lindelöf degree. A finite disjoint sum
takes the coordinatewise maximum of the six values.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

open Cardinal

namespace TopologyByExample.Cardinals.SingularTests

private theorem exists_sum_of (f : Family (aleph Ordinal.omega0))
    {c μ w L θ : Cardinal.{0}} (hc : 𝔠 < μ) (hm : μ ≤ aleph Ordinal.omega0)
    (hc₁ : aleph 1 ≤ c) (hc₂ : c ≤ μ) (hw : μ ≤ w) (hws : w ≤ θ)
    (hl : aleph 1 ≤ L) (hlw : L ≤ w) (hl' : L ≤ μ ∨ L = θ)
    (ht : θ = μ ∨ θ = μ ^ ℵ₀)
    (hb : ∃ (X : Type) (_ : TopologicalSpace X), Infinite X ∧ T2Space X ∧
      classicSixVec X = ![aleph 1, μ, μ, aleph 1, ℵ₀, θ]) :
    ∃ (X : Type) (_ : TopologicalSpace X), Infinite X ∧ T2Space X ∧
      classicSixVec X = ![c, μ, w, L, ℵ₀, θ] := by
  have ha : ∃ (X : Type) (_ : TopologicalSpace X), Infinite X ∧ T2Space X ∧
      classicSixVec X = ![aleph 1, μ, w, aleph 1, ℵ₀, θ] := by
    rcases hw.eq_or_lt with rfl | h
    · exact hb
    obtain ⟨X, t, hi, ht₂, hv⟩ := hb
    exact exists_weight hv h hws
  obtain ⟨X, tx, hix, htx, hx⟩ := ha
  obtain ⟨g⟩ := f.restrict (hc₂.trans hm)
  obtain ⟨Y, ty, hiy, hty, hy⟩ := exists_cells g hc₁
  have hv : ∃ (Z : Type) (_ : TopologicalSpace Z) (d v : Cardinal.{0}), Infinite Z ∧ T2Space Z ∧
      d ≤ μ ∧ v ≤ w ∧ classicSixVec Z = ![aleph 1, d, v, L, ℵ₀, L] := by
    rcases hl' with h | rfl
    · obtain ⟨g⟩ := f.restrict (h.trans hm)
      obtain ⟨Z, tz, d, v, hi, htz, hd, hv, he⟩ := Layers.exists_L_le (scheme hl g)
      exact ⟨Z, tz, d, v, hi, htz, hd.trans h, hv.trans hlw, he⟩
    · obtain ⟨g⟩ := f.restrict hm
      have h := hc₁.trans hc₂
      obtain ⟨Z, tz, hi, htz, he⟩ := Layers.exists_largerL (scheme h g)
        (density_eq g h hc hm) ht
      exact ⟨Z, tz, μ, L, hi, htz, le_rfl, hlw, he⟩
  obtain ⟨Z, tz, d, v, hiz, htz, hd, hv, hz⟩ := hv
  refine ⟨(X ⊕ Y) ⊕ Z, inferInstance, inferInstance, inferInstance, ?_⟩
  funext i
  rw [classicSixVec_sum, classicSixVec_sum, hx, hy, hz]
  fin_cases i <;> simp [hc₁, hc₂, hc₂.trans hw, hc₂.trans (hw.trans hws), hl, hd, hv,
    hlw.trans hws]

/-- Simultaneous adjustment of cellularity, weight and Lindelöf degree. -/
theorem exists_sum (f : Family (aleph Ordinal.omega0))
    {c μ w L θ : Cardinal.{0}} (hc : 𝔠 < μ) (hm : μ ≤ aleph Ordinal.omega0)
    (hc₁ : aleph 1 ≤ c) (hc₂ : c ≤ μ) (hw : μ ≤ w) (hws : w ≤ θ)
    (hl : aleph 1 ≤ L) (hlw : L ≤ w) (hl' : L ≤ μ ∨ L = θ)
    (ht : θ = μ ∨ θ = μ ^ ℵ₀) :
    ∃ (X : Type) (_ : TopologicalSpace X), Infinite X ∧ T2Space X ∧
      classicSixVec X = ![c, μ, w, L, ℵ₀, θ] := by
  refine exists_sum_of f hc hm hc₁ hc₂ hw hws hl hlw hl' ht ?_
  obtain ⟨g⟩ := f.restrict hm
  rcases ht with rfl | rfl
  · exact exists_base g hc hm
  · exact exists_product g hc hm

open Set

/-- Refine a dense subspace of any size strictly above the density, to raise
the Lindelöf degree without changing any other coordinate of the sum. -/
theorem raise_degree {X : Type} [TopologicalSpace X] [Infinite X] [T2Space X]
    {c μ w L θ : Cardinal.{0}} (hv : classicSixVec X = ![c, μ, w, aleph 1, ℵ₀, θ])
    (hl : μ < L) (hlw : L ≤ w) (hls : L ≤ θ) :
    ∃ (Z : Type) (_ : TopologicalSpace Z), Infinite Z ∧ T2Space Z ∧
      classicSixVec Z = ![c, μ, w, L, ℵ₀, θ] := by
  have hc : cellularity X = c := congrFun hv 0
  have hd : density X = μ := congrFun hv 1
  have hχ : character X = ℵ₀ := congrFun hv 4
  have hs : card X = θ := congrFun hv 5
  have hω := (aleph0_le_cellularity X).trans_eq hc
  have hcm := hc.ge.trans ((cellularity_le_density X).trans_eq hd)
  have hl₀ := hω.trans (hcm.trans hl.le)
  obtain ⟨D, hD, hm⟩ := exists_dense_mk_le_density X
  obtain ⟨U, hu⟩ := le_mk_iff_exists_set.mp (hls.trans_eq (hs.symm.trans (card_eq_mk X)))
  let E := D ∪ U
  have he : #E = L := by
    refine le_antisymm ((mk_union_le _ _).trans ?_)
      (hu.ge.trans (mk_le_mk_of_subset subset_union_right))
    exact (add_le_add ((hm.trans_eq hd).trans hl.le) hu.le).trans_eq (Cardinal.add_eq_self hl₀)
  have : Infinite E := aleph0_le_mk_iff.mp (hl₀.trans_eq he.symm)
  have hde : Dense E := hD.mono subset_union_left
  let B := (Subtype.val : E → X) ⁻¹' D
  have hb : Dense B := by
    rw [dense_iff_inter_open]
    rintro V hv' ⟨x, hx⟩
    obtain ⟨W, hw, rfl⟩ := isOpen_induced_iff.mp hv'
    obtain ⟨y, hy, hyd⟩ := dense_iff_inter_open.mp hD W hw ⟨x.val, hx⟩
    exact ⟨⟨y, Or.inl hyd⟩, hy, hyd⟩
  have hbμ : #B ≤ μ := by
    let f (x : B) : D := ⟨x.val.val, x.property⟩
    have hi : Function.Injective f :=
      fun _ _ h ↦ Subtype.ext (Subtype.ext (congrArg (fun x : D ↦ x.val) h))
    exact (mk_le_of_injective hi).trans (hm.trans_eq hd)
  have hu' : #(univ : Set E) = L := mk_univ.trans he
  have hbc : #(Bᶜ : Set E) = L := by
    rw [Set.compl_eq_univ_sdiff, mk_sdiff_eq_left infinite_univ
      (hbμ.trans_lt (hl.trans_eq hu'.symm)), hu']
  have hce : cellularity E ≤ c := (cellularity_dense_subtype hde).le.trans_eq hc
  have hχe := le_antisymm ((character_subtype_le E).trans_eq hχ) (aleph0_le_character E)
  obtain ⟨Y, t, d, hi, ht, _, hd', hy⟩ := PlateauDense.exists_vec hω hcm hl.le
    hce hχe ((card_eq_mk E).trans he) B hb hbμ hbc.ge
  refine ⟨X ⊕ Y, inferInstance, inferInstance, inferInstance, ?_⟩
  have hl₁ := (aleph_one_le_iff.mpr ((hω.trans hcm).trans_lt hl))
  funext i
  rw [classicSixVec_sum, hv, hy]
  fin_cases i <;> simp [hd', hlw, hl₁, hls]

/-- All degrees between ℵ₁ and the prescribed weight are possible. -/
theorem exists_sum_general (f : Family (aleph Ordinal.omega0))
    {c μ w L θ : Cardinal.{0}} (hc : 𝔠 < μ) (hm : μ ≤ aleph Ordinal.omega0)
    (hc₁ : aleph 1 ≤ c) (hc₂ : c ≤ μ) (hw : μ ≤ w) (hws : w ≤ θ)
    (hl : aleph 1 ≤ L) (hlw : L ≤ w) (ht : θ = μ ∨ θ = μ ^ ℵ₀) :
    ∃ (X : Type) (_ : TopologicalSpace X), Infinite X ∧ T2Space X ∧
      classicSixVec X = ![c, μ, w, L, ℵ₀, θ] := by
  rcases le_or_gt L μ with h | h
  · exact exists_sum f hc hm hc₁ hc₂ hw hws hl hlw (Or.inl h) ht
  obtain ⟨X, t, hi, ht₂, hv⟩ := exists_sum f hc hm hc₁ hc₂ hw hws le_rfl (hl.trans hlw)
    (Or.inl (hc₁.trans hc₂)) ht
  exact raise_degree hv h hlw (hlw.trans hws)

assert_standard_axioms exists_sum_general

end TopologyByExample.Cardinals.SingularTests

end
end _Consolidated_012

-- Source: TopologyByExample.Cardinals.LargePowerSingularRecipes
section _Consolidated_013

/-!
# Profiles at a singular density

The number of branches fixes the density at ℵ_ω. Its countable power
is strictly larger by König's theorem. The two successors of the continuum
still lie below ℵ_ω and supply the intermediate levels for cellularity
and Lindelöf degree. The weight is either the density or the size of
the countable power.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section

open Cardinal

namespace TopologyByExample.Cardinals.Coverage

namespace SingularRecipes

/-- The strictly ordered cardinal levels used at singular density. -/
noncomputable def scale : ℕ → Cardinal.{0}
  | 0 => ℵ₀
  | 1 => ℵ₁
  | 2 => aleph 2
  | 3 => 𝔠
  | 4 => Order.succ 𝔠
  | 5 => Order.succ (Order.succ 𝔠)
  | 6 => aleph Ordinal.omega0
  | n + 7 => (Order.succ^[n]) (aleph Ordinal.omega0 ^ ℵ₀)

/-- Arithmetic needed for all eight levels to be distinct. -/
abbrev Hyp : Prop := aleph.{0} 2 < (𝔠 : Cardinal.{0}) ∧ 𝔠 < aleph.{0} Ordinal.omega0

theorem scale_strictMono (h : Hyp) : StrictMono scale := by
  refine strictMono_nat_of_lt_succ fun n ↦ ?_
  match n with
  | 0 => exact aleph0_lt_aleph_one
  | 1 => exact aleph_lt_aleph.mpr (by norm_num : (1 : Ordinal) < 2)
  | 2 => exact h.1
  | 3 => exact Order.lt_succ _
  | 4 => exact Order.lt_succ _
  | 5 =>
    have hl := isNormal_aleph.{0}.map_isSuccLimit Ordinal.isSuccLimit_omega0
    exact hl.succ_lt (hl.succ_lt h.2)
  | 6 =>
    have ht := Cardinal.lt_power_cof_ord (aleph0_le_aleph Ordinal.omega0.{0})
    rw [ord_aleph, Ordinal.cof_omega Ordinal.isSuccLimit_omega0, Ordinal.cof_omega0] at ht
    exact ht
  | n + 7 =>
    change (Order.succ^[n]) _ < (Order.succ^[n + 1]) _
    rw [Function.iterate_succ_apply']
    exact Order.lt_succ _

/-- Levels of cellularity, weight, Lindelöf degree and cardinality respectively. -/
abbrev Params := ℕ × ℕ × ℕ × ℕ

/-- Normalising a choice of levels to its weak order. -/
def rank (p : Params) : Rank8 :=
  denseRankNat8 ![0, 3, p.1, 6, p.2.1, p.2.2.1, 0, p.2.2.2]

/-- The order constraints of the sum construction at these levels. -/
def valid (p : Params) : Bool :=
  let (c, w, L, t) := p
  decide (1 ≤ c ∧ c ≤ 6 ∧ 6 ≤ w ∧ w ≤ t ∧ 1 ≤ L ∧ L ≤ w ∧ t ≤ 7)

/-- Choices of levels for profiles excluded by GCH. -/
def recipes : List Params :=
  [(3, 6, 3, 7), (3, 6, 6, 7), (3, 7, 3, 7), (3, 7, 6, 7), (3, 7, 7, 7), (3, 6, 4, 6),
   (3, 6, 4, 7), (3, 7, 4, 7), (6, 6, 3, 7), (6, 7, 3, 7), (4, 6, 3, 6), (4, 6, 3, 7),
   (4, 6, 4, 7), (4, 6, 6, 7), (4, 7, 3, 7), (4, 7, 4, 7), (4, 7, 6, 7), (4, 7, 7, 7),
   (4, 6, 5, 6), (4, 6, 5, 7), (4, 7, 5, 7), (6, 6, 4, 7), (6, 7, 4, 7), (5, 6, 4, 6),
   (5, 6, 4, 7), (5, 7, 4, 7), (1, 6, 1, 6), (1, 6, 1, 7), (1, 6, 3, 6), (1, 6, 3, 7),
   (1, 6, 6, 6), (1, 6, 6, 7), (1, 7, 1, 7), (1, 7, 3, 7), (1, 7, 6, 7), (1, 7, 7, 7),
   (1, 6, 4, 6), (1, 6, 4, 7), (1, 7, 4, 7), (3, 6, 1, 6), (3, 6, 1, 7), (3, 7, 1, 7),
   (6, 6, 1, 6), (6, 6, 1, 7), (6, 7, 1, 7), (4, 6, 1, 6), (4, 6, 1, 7), (4, 7, 1, 7),
   (1, 6, 2, 6), (1, 6, 2, 7), (1, 7, 2, 7), (2, 6, 1, 6), (2, 6, 1, 7), (2, 7, 1, 7)]

theorem recipes_valid : recipes.all valid = true := by decide +kernel

theorem rank_realised (f : SingularTests.Family (aleph Ordinal.omega0))
    (h : Hyp) {p : Params} (hp : valid p = true) : Realised (rank p) := by
  obtain ⟨c, w, L, t⟩ := p
  simp only [valid, decide_eq_true_eq] at hp
  obtain ⟨hc, hc', hw, hwt, hl, hlw, ht⟩ := hp
  have hm := (scale_strictMono h).monotone
  have hl' : scale L ≤ scale 6 ∨ scale L = scale t := by
    rcases show L ≤ 6 ∨ L = t by omega with hle | he
    · exact Or.inl (hm hle)
    exact Or.inr (congrArg scale he)
  have hs : scale t = scale 6 ∨ scale t = scale 6 ^ ℵ₀ := by
    rcases show t = 6 ∨ t = 7 by omega with rfl | rfl
    · exact Or.inl rfl
    exact Or.inr rfl
  obtain ⟨X, tx, hi, hT, hv⟩ := SingularTests.exists_sum f h.2 le_rfl
    (hm hc) (hm hc') (hm hw) (hm hwt) (hm hl) (hm hlw) hl' hs
  refine ⟨X, tx, hi, hT, ?_⟩
  let v : Fin 8 → ℕ := ![0, 3, c, 6, w, L, 0, t]
  have he : classicEightVec X = fun i ↦ scale (v i) := by
    funext i
    fin_cases i
    · rfl
    · rfl
    · exact congrFun hv 0
    · exact congrFun hv 1
    · exact congrFun hv 2
    · exact congrFun hv 3
    · exact congrFun hv 4
    · exact congrFun hv 5
  rw [he, denseRank8_comp_strictMono (scale_strictMono h)]
  rfl

private theorem hyp_of_six
    (h : aleph.{0} 6 < (𝔠 : Cardinal.{0}) ∧ 𝔠 < aleph.{0} Ordinal.omega0) : Hyp := by
  have h₂ : (2 : Ordinal) < 6 := by exact_mod_cast (by decide : (2 : ℕ) < 6)
  exact ⟨(aleph_lt_aleph.mpr h₂).trans h.1, h.2⟩

end SingularRecipes

/-- First-countable profiles obtained simultaneously from a family at ℵ_ω. -/
def singularGaps : List Rank8 := SingularRecipes.recipes.map SingularRecipes.rank

theorem singularGaps_summary :
    singularGaps.length = 54 ∧ isStrictlySorted (singularGaps.map Rank8.key) = true ∧
      singularGaps.all (fun r ↦ !r.isGchRule) = true := by
  decide +kernel

theorem singularGaps_length : singularGaps.length = 54 := singularGaps_summary.1

theorem singularGaps_sorted : isStrictlySorted (singularGaps.map Rank8.key) = true :=
  singularGaps_summary.2.1

theorem singularGaps_nodup : singularGaps.Nodup :=
  nodup_of_isStrictlySorted_map Rank8.key singularGaps singularGaps_sorted

theorem singularGaps_not_gch {r : Rank8} (hr : r ∈ singularGaps) : r.isGchRule = false := by
  simpa using List.all_eq_true.mp singularGaps_summary.2.2 r hr

/-- All 54 profiles share a single sufficient hypothesis. -/
theorem singularGaps_realised (f : SingularTests.Family (aleph Ordinal.omega0))
    (h : aleph 6 < (𝔠 : Cardinal.{0}) ∧ 𝔠 < aleph.{0} Ordinal.omega0)
    {r : Rank8} (hr : r ∈ singularGaps) : Realised r := by
  obtain ⟨p, hp, rfl⟩ := List.mem_map.mp hr
  exact SingularRecipes.rank_realised f (SingularRecipes.hyp_of_six h)
    (List.all_eq_true.mp SingularRecipes.recipes_valid p hp)

/-- The same construction gives the first-countable profile allowed by GCH. -/
theorem smallDegree_of_singular (f : SingularTests.Family (aleph Ordinal.omega0))
    (h : aleph 6 < (𝔠 : Cardinal.{0}) ∧ 𝔠 < aleph.{0} Ordinal.omega0) : Realised smallDegree := by
  have he : smallDegree = SingularRecipes.rank (3, 6, 3, 6) := by decide +kernel
  rw [he]
  exact SingularRecipes.rank_realised f (SingularRecipes.hyp_of_six h) (by decide)

assert_standard_axioms singularGaps_realised
assert_standard_axioms smallDegree_of_singular

end TopologyByExample.Cardinals.Coverage

end
end _Consolidated_013
